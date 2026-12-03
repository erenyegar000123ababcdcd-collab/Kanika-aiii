# KANIKA AI — Android starter project

यह शुरुआती Android ऐप है: Gemini से chat, Hindi speech input/output, और YouTube/WhatsApp/Instagram/Facebook खोलने के quick actions।

## जरूरी बातें
- Gemini API key ऐप में केवल मौजूदा session के लिए डाली जाती है; ऐप उसे save नहीं करता।
- API key किसी से share न करें। पहले साझा की गई key को Google AI Studio में revoke करके नई key बनाएं।
- WhatsApp action केवल message composer/share screen खोलता है। भेजने से पहले आप खुद review और Send दबाते हैं।
- यह ऐप अभी unrestricted screen-touch/accessibility automation नहीं करता। Android में उसके लिए अलग, स्पष्ट user-granted Accessibility service और सुरक्षा समीक्षा चाहिए।
- Gemini API के उपयोग पर Google की quota और billing limits लागू हो सकती हैं।

## Build requirements
- JDK 17
- Android SDK Platform 35 और Build Tools
- Gradle 8.9 (AGP 8.7.3 के साथ)
- Android SDK का `ANDROID_HOME` environment variable

## Termux में build
Termux के हर device पर Android SDK/Gradle build environment आसानी से उपलब्ध नहीं होता। यदि आपके Termux में packages उपलब्ध हों:

```bash
pkg update && pkg upgrade
pkg install openjdk-17 gradle unzip
java -version
gradle --version
```

Android SDK Platform 35 और Build Tools 35.0.0 install होने चाहिए। SDK path अपने setup के अनुसार सेट करें:

```bash
export ANDROID_HOME="$HOME/Android/Sdk"
export PATH="$PATH:$ANDROID_HOME/platform-tools:$ANDROID_HOME/cmdline-tools/latest/bin"
```

Project folder में जाएँ और build करें:

```bash
cd KANIKA_AI
gradle assembleDebug
```

APK यहाँ बनेगा:

`app/build/outputs/apk/debug/app-debug.apk`

यदि Termux में Android SDK या compatible Gradle उपलब्ध न हो, तो AndroidIDE जैसे Android build environment में इसी project को खोलकर `assembleDebug` चलाएँ। केवल Termux में `gradle` install करने से Android SDK अपने आप install नहीं होता।

## फोन पर install
APK बनने के बाद:

```bash
adb install -r app/build/outputs/apk/debug/app-debug.apk
```

या APK को फोन के File Manager से खोलें और install अनुमति दें।

## उपयोग
1. ऐप खोलें।
2. Google AI Studio से अपनी Gemini API key बनाएं।
3. API key ऐप के key field में डालें।
4. सवाल लिखें या Speak दबाएँ।
5. Quick action से supported app खोलें।

## Project structure
- `app/src/main/java/com/kanika/ai/MainActivity.kt` — UI, voice, Gemini API, app intents
- `app/src/main/AndroidManifest.xml` — Android permissions
- `app/build.gradle.kts` — app build configuration
