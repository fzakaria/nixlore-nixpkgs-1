From: "SpidFightFR" <SpidFightFR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hash mismatch jaxlib (built with bazel and cuda support)
Date: Sat, 05 Oct 2024 15:10:28 +0000
Message-ID: <346686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346686
X-GitHub-Login: SpidFightFR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/6e6b3dd395c3b1eb9be9f2d096383a8d05add030/pkgs/development/python-modules/jaxlib/default.nix#L377

I get the following error (with cuda enabled):
```
error: hash mismatch in fixed-output derivation '/nix/store/wf16dhdpavb09vqssd0lvx622wy7n616-bazel-build-jaxlib-0.4.28-deps.tar.gz.drv':
         specified: sha256-VGNMf5/DgXbgsu1w5J1Pmrukw+7UO31BNU+crKVsX5k=
            got:    sha256-IjsUIfCLcZiAdwNAmM1ul0dxT6XAHpQCDNFnjIPp1gc=
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/346686
