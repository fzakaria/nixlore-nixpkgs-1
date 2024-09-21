From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] steam: decimate
Date: Sat, 21 Sep 2024 17:00:53 +0000
Message-ID: <341219.c2365253518@nixpkgs.nixlore.dev>
In-Reply-To: <341219@nixpkgs.nixlore.dev>
References: <341219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341219#issuecomment-2365253518
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvidia-x11 builds now, but it fails at steam-run-fhs
```
/nix/store/jyrilfxmzzpwig9myzyl572ccksm893y-steam-run-fhs /build
/nix/store/jyrilfxmzzpwig9myzyl572ccksm893y-steam-run-fhs/usr /nix/store/jyrilfxmzzpwig9myzyl572ccksm893y-steam-run-fhs /build
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-api.so': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-api.so.1': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-egl-xcb.so': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-egl-xcb.so.1': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-egl-xlib.so': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-egl-xlib.so.1': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-eglcore.so': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-eglcore.so.560.35.03': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-glcore.so': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-glcore.so.560.35.03': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-glsi.so': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-glsi.so.560.35.03': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-glvkspirv.so': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-glvkspirv.so.560.35.03': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-gpucomp.so': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-gpucomp.so.560.35.03': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-pkcs11-openssl3.so': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-pkcs11-openssl3.so.560.35.03': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-rtcore.so': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-rtcore.so.560.35.03': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-tls.so': Too many levels of symbolic links
cp: cannot stat '/nix/store/qx4ma712cnwiyl21ks5g3wzha28c86vm-steam-run-usr-multi/lib/libnvidia-tls.so.560.35.03': Too many levels of symbolic links
```
