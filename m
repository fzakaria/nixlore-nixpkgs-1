From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make gphoto2 group name configurable
Date: Mon, 11 Mar 2024 00:28:00 +0000
Message-ID: <294871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294871
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We should add an option `programs.gphoto2.group` to specify the group name created by `programs.gphoto2.enable = true;`:

- This allows users to use other names in case of collisions.
- Users can refer back to `config.programs.gphoto2.group` elsewhere in their configuration, avoiding the use of a magical string "camera".

### Steps to reproduce

N/A

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.21, NixOS, 24.05 (Uakari), 24.05pre594677.3030f185ba6a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(username): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294871
