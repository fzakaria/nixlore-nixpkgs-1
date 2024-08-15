From: "UnsolvedCypher" <UnsolvedCypher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: flameshot on Darwin
Date: Thu, 15 Aug 2024 01:24:02 +0000
Message-ID: <334739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334739
X-GitHub-Login: UnsolvedCypher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Be on Darwin
2. Build flameshot

### Build log

https://gist.github.com/UnsolvedCypher/ccb996025c0e680219dea76e50434134

### Notify maintainers

@scode @oxalica 

### Metadata

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.5.0, macOS 14.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.1`
 - channels(mmcmillan): `"darwin, home-manager"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

Happy to test fixes or provide any other information that I can

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334739
