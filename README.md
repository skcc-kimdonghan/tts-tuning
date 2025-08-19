# 🎯 TTS-Tuning: 40개 고정 문장 특화 TTS 모델

> **모델 학습과 간단한 음성 생성에 집중한 경량화된 TTS 개발 환경**

## 🚀 빠른 시작

```bash
# 1. 환경 설정
git clone <repository-url> tts-tuning
cd tts-tuning
python3 -m venv venv
source venv/bin/activate

# 2. PyTorch 및 의존성 설치 (자동)
./install_pytorch.sh

# 3. 음성 생성 테스트
python main.py --text "안녕하세요" --dialect standard
```

## 📊 프로젝트 개요

- **목표**: 40개 고정 문장에 특화된 고품질 TTS 모델 구축
- **지원 사투리**: 표준어, 경상도, 전라도, 충청도, 강원도, 제주도 (6개)
- **실행 방식**: `python main.py` 명령어로 간편 사용
- **개발 기간**: 2-3일

## 🏗️ 프로젝트 구조

```
tts-tuning/
├── main.py                 # 메인 실행 파일
├── requirements.txt        # 필수 패키지
├── install_pytorch.sh      # PyTorch 자동 설치
├── app/                    # TTS 애플리케이션 코드
│   ├── configs/            # 설정 파일들
│   ├── data/               # 데이터 저장소
│   │   ├── raw/            # 원본 데이터
│   │   ├── processed/      # 전처리된 데이터
│   │   ├── augmented/      # 증강된 데이터
│   │   └── metadata/       # 메타데이터
│   ├── models/             # 모델 구현
│   │   └── checkpoints/    # 모델 체크포인트
│   ├── training/           # 학습 로직
│   ├── utils/              # 공통 유틸리티
│   └── logs/               # 학습 로그
│       ├── training/       # 학습 로그
│       ├── evaluation/     # 평가 로그
│       ├── system/         # 시스템 로그
│       └── api/            # API 로그
└── docs/                   # 문서
```

## 📦 주요 기능

### 🎤 음성 생성
```bash
# 기본 음성 생성
python main.py --text "안녕하세요" --dialect standard

# 사투리 음성 생성
python main.py --text "고맙습니다" --dialect gyeongsang --output "sample.wav"

# 특정 문장 ID 사용
python main.py --sentence_id 1 --dialect jeolla
```

### 🚀 모델 학습
```bash
# 모델 학습 시작
python main.py --mode train

# 설정 파일 지정
python main.py --mode train --config configs/custom_config.yaml
```

## 🔧 설치 가이드

### 📋 시스템 요구사항
- **Python**: 3.9+ (3.10 권장)
- **OS**: macOS 10.14+ 또는 Ubuntu 20.04+
- **GPU**: RTX 3090+ (A100 권장, CPU도 지원)
- **Storage**: 최소 5GB

### 🚀 자동 설치 (권장)

```bash
# 1. 저장소 클론 및 이동
git clone <repository-url> tts-tuning
cd tts-tuning

# 2. 가상환경 생성 및 활성화
python3 -m venv venv
source venv/bin/activate

# 3. PyTorch 자동 설치 (환경 감지)
./install_pytorch.sh

# 4. 설치 확인
python -c "import torch; import librosa; print('✅ 설치 완료')"
```

### 🛠️ 수동 설치

#### macOS
```bash
# 기본 패키지 (선택사항)
brew install python@3.10 libsndfile

# PyTorch CPU 버전
pip install torch torchvision torchaudio
pip install -r requirements.txt
```

#### Linux (Ubuntu)
```bash
# 시스템 의존성
sudo apt update
sudo apt install -y python3.10 python3.10-venv python3-pip build-essential libsndfile1 ffmpeg

# PyTorch (CUDA 지원)
pip install torch torchvision torchaudio --index-url https://download.pytorch.org/whl/cu118
pip install -r requirements.txt
```

### 📦 핵심 의존성

| 패키지 | 버전 | 용도 |
|--------|------|------|
| torch | ≥2.0.0 | 딥러닝 프레임워크 |
| librosa | ≥0.10.0 | 오디오 처리 |
| whisper | ≥20231117 | STT 전처리 |
| numpy | ≥1.24.0,<2.0.0 | 수치 연산 |
| tensorboard | ≥2.15.0 | 학습 모니터링 |

### ❌ 문제 해결

#### PyTorch 설치 오류
```bash
# 오류: Could not find a version that satisfies the requirement torch
# 해결: 자동 설치 스크립트 사용
./install_pytorch.sh
```

#### NumPy 호환성 문제
```bash
# 오류: NumPy 1.x cannot be run in NumPy 2.x
# 해결: NumPy 다운그레이드
pip install "numpy<2.0"
```

#### librosa 설치 오류
```bash
# macOS: brew install libsndfile
# Ubuntu: sudo apt install -y libsndfile1-dev libfftw3-dev
```

## 📚 문서

- [📝 환경설정 필수](docs/환경설정_필수.md) - 간소화된 환경 설정
- [📋 기능명세서 & WBS](docs/2.%20기능명세서%20&%20WBS.md) - 프로젝트 계획
- [📊 프로젝트 계획](docs/1.%20project-plans.md) - 상세 프로젝트 계획

## 🎯 개발 로드맵

### Day 1: Foundation & Data ✅
- ✅ 환경 설정 및 app/ 폴더 구조 생성
- ✅ PyTorch 자동 설치 스크립트 완성
- ✅ Git 저장소 및 .gitignore 설정
- ✅ 프로젝트 문서 작성
- ⏳ 40개 목표 문장 정의 (app/configs/)
- ⏳ 기본 데이터 처리 파이프라인 (app/utils/)

### Day 2: Model Development  
- ⏳ 통합 TTS 모델 구현 (app/models/)
- ⏳ 학습 파이프라인 구축 (app/training/)
- ⏳ A100 최적화 학습 시작
- ⏳ TensorBoard 모니터링 설정 (app/logs/)

### Day 3: Integration & Testing
- ⏳ main.py CLI 인터페이스 완성
- ⏳ 모델 성능 최적화
- ⏳ 음성 생성 테스트 (app/data/output/)
- ⏳ 최종 테스트 및 문서화

## 🎵 지원 사투리

| 사투리 | 코드 | 지역 |
|--------|------|------|
| 표준어 | standard | 서울/경기 |
| 경상도 | gyeongsang | 부산/대구 |
| 전라도 | jeolla | 광주/전라 |
| 충청도 | chungcheong | 대전/충청 |
| 강원도 | gangwon | 춘천/강원 |
| 제주도 | jeju | 제주 |

## 📈 성능 목표

| 지표 | 목표 | 측정 방법 |
|------|------|----------|
| 추론 속도 | <0.5초 | 평균 100회 측정 |
| MOS 점수 | >4.0 | 인간 평가 |
| MCD 점수 | <5.0dB | Mel-cepstral distortion |
| 모델 크기 | <500MB | 압축된 체크포인트 |

## 🤝 기여하기

1. 이슈 등록 또는 기능 제안
2. Fork & 브랜치 생성
3. 변경사항 커밋
4. Pull Request 제출

## 📄 라이선스

[MIT License](LICENSE)

---

**🎤 40개 문장으로 완벽한 한국어 TTS를 만들어보세요!**
