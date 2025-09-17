# Hello Vibe iOS 앱 개발 가이드

Swift 언어를 사용하여 Xcode에서 'Hello Vibe' 텍스트와 이모지를 출력하는 간단한 iOS 앱을 만드는 방법을 설명합니다.

## 요구사항

- **Xcode**: 최신 버전 (Xcode 14.0 이상 권장)
- **iOS 배포 타겟**: iOS 15.0 이상
- **macOS**: macOS Monterey (12.0) 이상
- **Apple Developer Account**: 실제 기기에서 테스트하려는 경우

## 프로젝트 생성

### 1. 새 프로젝트 만들기

1. Xcode를 실행합니다
2. "Create a new Xcode project" 선택
3. **iOS** 탭에서 **App** 템플릿 선택
4. **Next** 클릭

### 2. 프로젝트 설정

- **Product Name**: HelloVibeApp
- **Interface**: SwiftUI
- **Language**: Swift
- **Bundle Identifier**: com.yourname.hellovibeapp
- **Team**: 개발자 계정 선택 (선택사항)
- **Use Core Data**: 체크 해제
- **Include Tests**: 선택사항

### 3. 저장 위치 선택

원하는 폴더에 프로젝트를 저장합니다.

## 코드 구현

### ContentView.swift 수정

프로젝트가 생성되면 `ContentView.swift` 파일을 다음과 같이 수정합니다:

```swift
import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            // 메인 텍스트
            Text("Hello Vibe")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(.primary)
            
            // 이모지
            Text("✨🎉🚀")
                .font(.system(size: 50))
            
            // 추가 메시지
            Text("Welcome to your awesome app!")
                .font(.title3)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
        }
        .padding()
        .background(
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
        )
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
```

### 앱 아이콘 및 표시 이름 설정 (선택사항)

1. **Assets.xcassets** 폴더의 **AppIcon**에서 앱 아이콘 설정
2. **Info.plist**에서 **Bundle display name**을 "Hello Vibe"로 변경

## 빌드 및 실행

### 시뮬레이터에서 실행

1. Xcode 상단의 스키마 선택기에서 원하는 iOS 시뮬레이터 선택 (예: iPhone 14)
2. **⌘ + R** 또는 **Product > Run** 클릭
3. 시뮬레이터가 실행되며 앱이 자동으로 설치됩니다

### 실제 기기에서 실행

1. iOS 기기를 Mac에 연결
2. 기기를 스키마 선택기에서 선택
3. **⌘ + R** 또는 **Product > Run** 클릭
4. 기기에서 개발자 신뢰 설정 (설정 > 일반 > VPN 및 기기 관리)

## 프로젝트 구조

```
HelloVibeApp/
├── HelloVibeApp.swift          # 앱의 진입점
├── ContentView.swift           # 메인 화면 UI
├── Assets.xcassets/           # 이미지, 아이콘 등 리소스
├── Preview Content/           # SwiftUI 프리뷰용 리소스
└── Info.plist                # 앱 설정 정보
```

## 추가 기능 확장 아이디어

- **애니메이션**: 텍스트나 이모지에 애니메이션 효과 추가
- **색상 테마**: 다크 모드 지원 및 커스텀 색상 팔레트
- **사운드**: 앱 실행 시 효과음 재생
- **인터랙션**: 버튼 탭으로 다른 메시지나 이모지 변경
- **다국어 지원**: 한국어, 영어 등 다양한 언어 지원

## 문제 해결

### 일반적인 오류

- **빌드 오류**: Clean Build Folder (**⌘ + Shift + K**)
- **시뮬레이터 문제**: 시뮬레이터 재시작 또는 다른 디바이스 선택
- **코드 오류**: 구문 오류 확인 및 자동완성 활용

### 유용한 단축키

- **⌘ + R**: 실행
- **⌘ + B**: 빌드
- **⌘ + Shift + K**: 클린 빌드
- **⌘ + Option + P**: SwiftUI 프리뷰 새로고침

## 학습 리소스

- [Apple Swift 공식 문서](https://swift.org/documentation/)
- [SwiftUI 튜토리얼](https://developer.apple.com/tutorials/swiftui)
- [iOS 개발 가이드](https://developer.apple.com/ios/)

---

**축하합니다!** 🎉 첫 번째 iOS 앱을 성공적으로 만들었습니다. 이제 더 복잡한 기능들을 추가해보세요!