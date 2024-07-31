From: "sleirsgoevy" <sleirsgoevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OrganicMaps shows only black screen
Date: Wed, 31 Jul 2024 17:55:23 +0000
Message-ID: <331344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331344
X-GitHub-Login: sleirsgoevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The OrganicMaps app only shows a black screen if llvmpipe driver is forced using LIBGL_ALWAYS_SOFTWARE=1, the map is not displayed. The Flathub version of OrganicMaps works fine.

### Steps to reproduce

`nix-shell -p organicmaps --run 'LIBGL_ALWAYS_SOFTWARE=1 OMaps'`

Then confirm the open-source notice and download any region, and the broken map view will open.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331344
