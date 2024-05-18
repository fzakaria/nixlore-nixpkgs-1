From: "RungeCC" <RungeCC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can not open Mathematica's documentation file
Date: Sat, 18 May 2024 21:04:57 +0000
Message-ID: <312742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312742
X-GitHub-Login: RungeCC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
As the title is

### Steps To Reproduce
Steps to reproduce the behavior:
1. install mathematica version 14.0.0
2. try open some documentation files by press `F1` on some symbol, or just click the entry in the search result in help center page
3. nothing happens

### Expected behavior
Documentation of such symbol shall be open.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/50059102/2c5364f0-2e80-4b4b-b28f-72f6da74e2ab)

### Additional context
Start mathematica from cli, it gives a bunch of errors about `Qt`:
```
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by kde-open)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/mqrckczy20ii641lh2q90gffn275bg27-kio-6.2.0/lib/libKF6KIOWidgets.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/mqrckczy20ii641lh2q90gffn275bg27-kio-6.2.0/lib/libKF6KIOGui.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/mqrckczy20ii641lh2q90gffn275bg27-kio-6.2.0/lib/libKF6KIOCore.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/ih36fqdm0w4ihsb5vvzj06gyxvksfaq2-kjobwidgets-6.2.0/lib/libKF6JobWidgets.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/bzzz7hr0m1p8qcvydw4rfk7fnn96f4zj-kservice-6.2.0/lib/libKF6Service.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/kw9kddi8mvp4g9gr57cz49bmjx39s5f1-solid-6.2.0/lib/libKF6Solid.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/6nsybgbdrsqpyhxvakplmxzfsdyxk3da-kcompletion-6.2.0/lib/libKF6Completion.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/96b2xhhpm1v3ql2yprvmbb02f37pd38i-kcoreaddons-6.2.0/lib/libKF6CoreAddons.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/ypgqh9s46hq35jan3an92nyr5hj9l573-kwidgetsaddons-6.2.0/lib/libKF6WidgetsAddons.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/n8jgfk902kj16pjwhv73fbrqzziayvir-ki18n-6.2.0/lib/libKF6I18n.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/634d8dwdkfm7q4klchydpnw2sbv39j4n-kconfig-6.2.0/lib/libKF6ConfigCore.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/8ygksfdrkyvmh967w9429nddhqqsa9jn-qtbase-6.7.0/lib/libQt6Concurrent.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/qqdl7hmvvqlfzakwrixhf11ly0f7s87n-kiconthemes-6.2.0/lib/libKF6IconWidgets.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/g5573nrp0h5cvp82zna6nwn98xrfc9jb-kwindowsystem-6.2.0/lib/libKF6WindowSystem.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/qqdl7hmvvqlfzakwrixhf11ly0f7s87n-kiconthemes-6.2.0/lib/libKF6IconThemes.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/my4lwzfl3ggc8mm8gqzh6x3dszg3rc95-kcolorscheme-6.2.0/lib/libKF6ColorScheme.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/634d8dwdkfm7q4klchydpnw2sbv39j4n-kconfig-6.2.0/lib/libKF6ConfigGui.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/ybglaqgp4fqpvqqw94pp18q6svkkmqx4-kguiaddons-6.2.0/lib/libKF6GuiAddons.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/1jmc3cby865bp8z9jvv70wfmhiblrbbk-kcrash-6.2.0/lib/libKF6Crash.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/6hmlfm5wv45vz8ww7cycp7hkkxgyk2ch-kauth-6.2.0/lib/libKF6AuthCore.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/csnp5dz2c5mwj5sa4xh08d66x6ffibbs-knotifications-6.2.0/lib/libKF6Notifications.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/46nwi6n87avsh3s9frhzgqc4vyf2l2g5-kcodecs-6.2.0/lib/libKF6Codecs.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/m48xxay653liimp4h1dirljw7k2hp4x5-qtsvg-6.7.0/lib/libQt6Svg.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/qnxa5j3nysbynng3kjibd89bk7346s5a-kconfigwidgets-6.2.0/lib/libKF6ConfigWidgets.so.6)
kde-open: /nix/store/81dsqkc6jvgfw250pwmqh9dfw02dbr9j-mathematica-14.0.0/libexec/Mathematica/SystemFiles/Libraries/Linux-x86-64/Qt/lib/libQt6Core.so.6: version `Qt_6.7' not found (required by /nix/store/qq9vlmaj0y2kp1wfszmrqsdrxhrkp36d-karchive-6.2.0/lib/libKF6Archive.so.6)
```
### Notify maintainers

@herberteuler

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.30, NixOS, 24.05 (Uakari), 24.05.20240512.2057814`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/vsbi6gfwf2bdamw0d0d9xndb1rrxfnbk-source`
```
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/312742
