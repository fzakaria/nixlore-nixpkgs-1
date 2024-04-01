From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hyprshade: Default shaders not found
Date: Mon, 01 Apr 2024 12:41:44 +0000
Message-ID: <300676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300676
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Shaders from [upstream](https://github.com/loqusion/hyprshade/tree/main/shaders) aren't found by hyprshade

### Steps to reproduce

```fish
hyprshade ls --long
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05.20240325.57e6b3a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/161i7cxz0w0raqmrj88z86cj66babp9z-source`

## Notify maintainers
@willswats

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300676
