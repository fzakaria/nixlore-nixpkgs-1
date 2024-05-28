From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lmstudio: build fails with hash-mismatch
Date: Tue, 28 May 2024 22:05:31 +0000
Message-ID: <315452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315452
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```console
[user@nixos]$ NIXPKGS_ALLOW_UNFREE=1 nix shell --impure github:NixOS/nixpkgs/master#lmstudio
error: hash mismatch in fixed-output derivation '/nix/store/ckijj426ghwa7aj1cr0zba8lkn0z6kf4-LM_Studio-0.2.22.AppImage.drv':
         specified: sha256-hcV8wDhulFAxHDBDKicpEGovwcsn9RaIi/idUz+YzD8=
            got:    sha256-HoAVUU5Z5ueGMSybhT0OKV611v1yU5am0wy0GsCUmvk=
```
https://github.com/NixOS/nixpkgs/blob/bfb7a882678e518398ce9a31a881538679f6f092/pkgs/by-name/lm/lmstudio/linux.nix#L11

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315452
