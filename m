From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.catppuccin: 1.3.2 -> 2.2.0, catppuccin-gtk: 0.7.1 -> 0.7.2
Date: Wed, 21 Feb 2024 10:38:31 +0000
Message-ID: <290391.c1956362394@nixpkgs.nixlore.dev>
In-Reply-To: <290391@nixpkgs.nixlore.dev>
References: <290391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290391#issuecomment-1956362394
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 290391` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- catppuccin-gtk

  4 packages built:

- python311Packages.catppuccin
- python311Packages.catppuccin.dist
- python312Packages.catppuccin
- python312Packages.catppuccin.dist
```bash
error: builder for '/nix/store/0sy6ffxai32ccym5ghg468fyxchlzjlq-catppuccin-gtk-0.7.1.drv' failed with exit code 1;
       last 10 log lines:
       > colloid/install.sh: interpreter directive changed from "#! /usr/bin/env bash" to "/nix/store/5l50g7kzj7v0rdhshld1vx46rf2k5lf9-bash-5.2p26/bin/bash"
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > Traceback (most recent call last):
       >   File "/build/source/install.py", line 12, in <module>
       >     from scripts.ctp_colors import ctp_colors, get_all_accent
       >   File "/build/source/scripts/ctp_colors.py", line 1, in <module>
       >     from catppuccin import Flavour
       > ImportError: cannot import name 'Flavour' from 'catppuccin' (/nix/store/llnjnn7gjqci576ikjjkqahzvp8fp3l5-python3-3.11.7-env/lib/python3.11/site-packages/catppuccin/__init__.py)
       For full logs, run 'nix log /nix/store/0sy6ffxai32ccym5ghg468fyxchlzjlq-catppuccin-gtk-0.7.1.drv'.
```
