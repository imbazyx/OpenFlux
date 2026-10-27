@echo off
set ANDROID_HOME=C:\Users\imbazyx\AppData\Local\Android\Sdk
set ANDROID_NDK_HOME=C:\Users\imbazyx\AppData\Local\Android\Sdk\ndk\android-ndk-r27
set ANDROID_SDK_ROOT=%ANDROID_HOME%
set JAVA_TOOL_OPTIONS=-Dfile.encoding=UTF-8
set PATH=C:\Users\imbazyx\go\pkg\mod\golang.org\toolchain@v0.0.1-go1.26.4.windows-amd64\bin;C:\Program Files\Go\bin;C:\Users\imbazyx\go\bin;C:\Program Files\Java\jdk-17\bin;C:\Users\imbazyx\AppData\Local\Android\Sdk\platform-tools;C:\Program Files\Git\cmd;%PATH%
set GOTOOLCHAIN=
set GOFLAGS=
cd /d D:\project\OpenFluxAndroid\OpenFlux\mobile
gomobile bind -target=android/arm64,android/amd64 -javapkg=io.openflux.bridge -ldflags="-checklinkname=0 -s -w" -o D:\project\OpenFluxAndroid\androidApp\libs\openflux.aar -v . 2>&1
echo BUILD_EXIT=%ERRORLEVEL%
