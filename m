From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: v2ray-geoip
Date: Sun, 22 Oct 2023 11:19:12 +0000
Message-ID: <262723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/262723
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. On da443e5366f1ccf5dd940f3d145a4b7835091a20, build *v2ray-geoip*

Probably we can pin to buildGo120Module?

### Build log

```
this derivation will be built:
  /nix/store/9j0xf506iw1pv5fil4lah2rxp65dlbpz-v2ray-geoip-2023-10.drv
building '/nix/store/9j0xf506iw1pv5fil4lah2rxp65dlbpz-v2ray-geoip-2023-10.drv'...
unpacking sources
unpacking source archive /nix/store/6hflxbzxyydiqzn290bxl1vzb06cjsph-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
no configure script, doing nothing
building
panic: qtls.ClientSessionState doesn't match

goroutine 1 [running]:
github.com/quic-go/qtls-go1-20.init.0()
        github.com/quic-go/qtls-go1-20@v0.1.1/unsafe.go:14 +0x2d8
error: builder for '/nix/store/9j0xf506iw1pv5fil4lah2rxp65dlbpz-v2ray-geoip-2023-10.drv' failed with exit code 2;
```

### Notify maintainers

@NickCao

### Metadata

https://github.com/NixOS/nixpkgs/commit/da443e5366f1ccf5dd940f3d145a4b7835091a20

---
GitHub: https://github.com/NixOS/nixpkgs/issues/262723
