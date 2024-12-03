From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zepp-simulator: init at 2.0.2
Date: Tue, 03 Dec 2024 12:23:43 +0000
Message-ID: <346379.c2514419416@nixpkgs.nixlore.dev>
In-Reply-To: <346379@nixpkgs.nixlore.dev>
References: <346379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346379#issuecomment-2514419416
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
auto-patchelf: 5 dependencies could not be satisfied
error: auto-patchelf could not satisfy dependency libfdt.so.1 wanted by /nix/store/p3bl2872ajsbhkrwjf3c9ri8bl2al6lg-zepp-simulator-2.0.2/opt/simulator/resources/firmware/qemu_linux/qemu-system-arm
error: auto-patchelf could not satisfy dependency libcapstone.so.4 wanted by /nix/store/p3bl2872ajsbhkrwjf3c9ri8bl2al6lg-zepp-simulator-2.0.2/opt/simulator/resources/firmware/qemu_linux/qemu-system-arm
error: auto-patchelf could not satisfy dependency libjpeg.so.8 wanted by /nix/store/p3bl2872ajsbhkrwjf3c9ri8bl2al6lg-zepp-simulator-2.0.2/opt/simulator/resources/firmware/qemu_linux/qemu-system-arm
error: auto-patchelf could not satisfy dependency libgbm.so.1 wanted by /nix/store/p3bl2872ajsbhkrwjf3c9ri8bl2al6lg-zepp-simulator-2.0.2/opt/simulator/resources/firmware/qemu_linux/qemu-system-arm
error: auto-patchelf could not satisfy dependency libcurl-gnutls.so.4 wanted by /nix/store/p3bl2872ajsbhkrwjf3c9ri8bl2al6lg-zepp-simulator-2.0.2/opt/simulator/resources/firmware/qemu_linux/qemu-system-arm
auto-patchelf failed to find all the required dependencies.
Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```
