From: "RemcoSchrijver" <RemcoSchrijver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flutter can't detect built-in Android Studio JDK (JBR) and connected device
Date: Mon, 06 May 2024 12:09:23 +0000
Message-ID: <309467.c2095867801@nixpkgs.nixlore.dev>
In-Reply-To: <309467@nixpkgs.nixlore.dev>
References: <309467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309467#issuecomment-2095867801
X-GitHub-Login: RemcoSchrijver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you provide a flake or nix file that allows for replicating your environment, because using my dev environments I cannot replicate this issue.

```
[✓] Flutter (Channel stable, 3.19.4, on NixOS 24.05 (Uakari) 6.6.24, locale en_US.UTF-8)
    • Flutter version 3.19.4 on channel stable at /nix/store/wiwqsx1cl7p5hqnxjdfj83fxiwav6xbj-flutter-wrapped-3.19.4-sdk-links
    • Upstream repository https://github.com/flutter/flutter.git
    • Framework revision nixpkgs000 (), 1970-01-01 00:00:00
    • Engine revision a5c24f538d
    • Dart version 3.3.2
    • DevTools version 2.31.1

[✓] Android toolchain - develop for Android devices (Android SDK version 33.0.2)
    • Android SDK at /nix/store/b9998grlb835879syniymh5g0v7h3c2y-android-sdk-env/share/android-sdk
    • Platform android-33, build-tools 33.0.2
    • ANDROID_HOME = /nix/store/b9998grlb835879syniymh5g0v7h3c2y-android-sdk-env/share/android-sdk
    • ANDROID_SDK_ROOT = /nix/store/b9998grlb835879syniymh5g0v7h3c2y-android-sdk-env/share/android-sdk
    • Java binary at: /nix/store/wllh79pkkw8l8b06jrv63y9rgvnvndhm-android-studio-stable-2023.2.1.24-unwrapped/jbr/bin/java
    • Java version OpenJDK Runtime Environment (build 17.0.9+0-17.0.9b1087.7-11185874)
    • All Android licenses accepted.

[✓] Chrome - develop for the web
    • CHROME_EXECUTABLE = /home/remco/.nix-profile/bin/chromium

[✓] Linux toolchain - develop for Linux desktop
    • clang version 17.0.6
    • cmake version 3.29.2
    • ninja version 1.11.1
    • pkg-config version 0.29.2

[✓] Android Studio (version 2023.1)
    • Android Studio at /nix/store/51qj1qsns3arj8lj3izngkb7vxk1zcnw-android-studio-stable-2023.1.1.26-unwrapped
    • Flutter plugin can be installed from:
      🔨 https://plugins.jetbrains.com/plugin/9212-flutter
    • Dart plugin can be installed from:
      🔨 https://plugins.jetbrains.com/plugin/6351-dart
    • Java version OpenJDK Runtime Environment (build 17.0.7+0-17.0.7b1000.6-10550314)

[✓] Android Studio (version 2023.2)
    • Android Studio at /nix/store/wllh79pkkw8l8b06jrv63y9rgvnvndhm-android-studio-stable-2023.2.1.24-unwrapped
    • Flutter plugin can be installed from:
      🔨 https://plugins.jetbrains.com/plugin/9212-flutter
    • Dart plugin can be installed from:
      🔨 https://plugins.jetbrains.com/plugin/6351-dart
    • Java version OpenJDK Runtime Environment (build 17.0.9+0-17.0.9b1087.7-11185874)

[✓] IntelliJ IDEA Ultimate Edition (version 2023.3)
    • IntelliJ at /nix/store/zqmd2kcmk2pzz0z5lj1n37fplciq7p74-idea-ultimate-2023.3.1/idea-ultimate
    • Flutter plugin can be installed from:
      🔨 https://plugins.jetbrains.com/plugin/9212-flutter
    • Dart plugin can be installed from:
      🔨 https://plugins.jetbrains.com/plugin/6351-dart

[✓] Connected device (2 available)
    • Linux (desktop) • linux  • linux-x64      • NixOS 24.05 (Uakari) 6.6.24
    • Chrome (web)    • chrome • web-javascript • Chromium 123.0.6312.86

[✓] Network resources
    • All expected network resources are available.

• No issues found!
```

With nix-info:

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.24, NixOS, 24.05 (Uakari), 24.05.20240403.fd281bd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.05, nixos-hardware"`
 - nixpkgs: `/nix/store/n2g5cqwv8qf5p6vjxny6pg3blbdij12k-source`
```
