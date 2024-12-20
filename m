From: "MH0386" <MH0386@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_flutter_3.24.4_=E2=86=92_3.27.0?=
Date: Fri, 20 Dec 2024 20:47:47 +0000
Message-ID: <364874.c2557696839@nixpkgs.nixlore.dev>
In-Reply-To: <364874@nixpkgs.nixlore.dev>
References: <364874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364874#issuecomment-2557696839
X-GitHub-Login: MH0386
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/compilers/flutter/versions/3_27
>
> We already 3.27, what are we missing?

It is in the beta channel; however, 3.27.1 is now stable.
```
┌───────────────────< @ ~ 
└─➜ nix-shell -p flutter327
```
```
┌───────────────────< @ ~ via ❄️  impure (shell)
└─➜ flutter doctor
Doctor summary (to see all details, run flutter doctor -v):
[✓] Flutter (Channel beta, 3.27.0-0.1.pre, on NixOS 25.05 (Warbler) 6.11.11, locale en_US.UTF-8)
[✓] Android toolchain - develop for Android devices (Android SDK version 34.0.0)
[✗] Chrome - develop for the web (Cannot find Chrome executable at google-chrome)
    ! Cannot find Chrome. Try setting CHROME_EXECUTABLE to a Chrome executable.
[✓] Linux toolchain - develop for Linux desktop
[✓] Android Studio (version 2024.2)
[✓] Connected device (1 available)
[✓] Network resources

! Doctor found issues in 1 category.
```
