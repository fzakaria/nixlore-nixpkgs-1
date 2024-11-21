From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Requesting Electron on darwin
Date: Thu, 21 Nov 2024 01:16:43 +0000
Message-ID: <357731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357731
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since electron build from source pr there is a lot of packages that don't have darwin support like element when electron should in theory work on darwin

### Steps to reproduce
1. build `element-desktop` on a darwin machine
2. The unsupported platform warning

## Technical details
```
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.1.0, macOS 15.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/jfdpyszsgvsnz68y36qi65irx7r6a52q-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357731
