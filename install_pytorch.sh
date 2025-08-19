#!/bin/bash
# PyTorch 설치 스크립트 - 환경에 맞게 자동 선택

set -e

echo "🔍 시스템 환경을 확인하는 중..."

# 운영체제 확인
OS=$(uname -s)
echo "운영체제: $OS"

# CUDA 확인
if command -v nvidia-smi &> /dev/null; then
    CUDA_AVAILABLE=true
    CUDA_VERSION=$(nvidia-smi | grep "CUDA Version" | awk '{print $9}' | cut -d. -f1,2)
    echo "✅ CUDA 감지됨: $CUDA_VERSION"
else
    CUDA_AVAILABLE=false
    echo "❌ CUDA 없음 - CPU 버전으로 설치"
fi

# 가상환경 확인
if [[ "$VIRTUAL_ENV" != "" ]]; then
    echo "✅ 가상환경 활성화됨: $VIRTUAL_ENV"
else
    echo "⚠️ 가상환경이 활성화되지 않았습니다."
    echo "먼저 'source venv/bin/activate'를 실행하세요."
    exit 1
fi

# pip 업그레이드
echo "📦 pip 업그레이드 중..."
pip install --upgrade pip wheel setuptools

# PyTorch 설치
echo "🔥 PyTorch 설치 중..."

if [[ "$CUDA_AVAILABLE" == true && "$OS" == "Linux" ]]; then
    # CUDA 지원 Linux 환경
    echo "🚀 CUDA 지원 PyTorch 설치..."
    if [[ "$CUDA_VERSION" == "11.8" ]]; then
        pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu118
    elif [[ "$CUDA_VERSION" == "12."* ]]; then
        pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu121
    else
        echo "⚠️ 지원되지 않는 CUDA 버전. CPU 버전으로 설치합니다."
        pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu
    fi
elif [[ "$OS" == "Darwin" ]]; then
    # macOS 환경 (Apple Silicon or Intel)
    echo "🍎 macOS PyTorch 설치..."
    if [[ $(uname -m) == "arm64" ]]; then
        echo "Apple Silicon (M1/M2) 감지됨"
    else
        echo "Intel Mac 감지됨"
    fi
    pip install torch torchvision torchaudio
else
    # CPU 전용 환경
    echo "💻 CPU 전용 PyTorch 설치..."
    pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cpu
fi

# 나머지 패키지 설치
echo "📦 나머지 패키지들 설치 중..."
pip install -r requirements.txt

# 설치 확인
echo "🔍 설치 확인 중..."
python -c "
import torch
print(f'✅ PyTorch 버전: {torch.__version__}')
print(f'✅ CUDA 사용 가능: {torch.cuda.is_available()}')
if torch.cuda.is_available():
    print(f'✅ CUDA 장치 수: {torch.cuda.device_count()}')
    print(f'✅ 현재 장치: {torch.cuda.get_device_name(0)}')
else:
    print('💻 CPU 모드로 동작')
"

echo ""
echo "🎉 PyTorch 설치가 완료되었습니다!"
echo ""
echo "다음 명령어로 테스트해보세요:"
echo "python -c \"import torch; print('PyTorch 버전:', torch.__version__)\""
