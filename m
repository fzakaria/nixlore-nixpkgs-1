From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nvidia-x11
Date: Wed, 20 Nov 2024 19:51:12 +0000
Message-ID: <357643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357643
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

Run nix flake update and nixos-rebuild switch --flake to update to the latest nixos-unstable. Nvidia fails to build.

## Additional context

![NvidiaBuildFailure](https://github.com/user-attachments/assets/b99e0df7-02cd-4240-a8b5-ab5901c06e4d)

## Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.8, NixOS, 25.05 (Warbler), 25.05.20241115.5e4fbfb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `""`
 - nixpkgs: `/nix/store/hfz1qqd0z8amlgn8qwich1dvkmldik36-source`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357643
