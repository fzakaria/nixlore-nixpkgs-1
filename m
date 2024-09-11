From: "pacjo" <pacjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom quits immediately with `INTERPRETER PANIC - Unable to load font`
Date: Wed, 11 Sep 2024 14:48:51 +0000
Message-ID: <341200.c2343896951@nixpkgs.nixlore.dev>
In-Reply-To: <341200@nixpkgs.nixlore.dev>
References: <341200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341200#issuecomment-2343896951
X-GitHub-Login: pacjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, for a moment I thought it was caused by running it without arguments. I tried the same file, but it still fails (it's on a different pc too with kde plasma on nixos unstable, previous was on GNOME)

system info for good measure:
```console
~ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.47, NixOS, 24.11 (Vicuna), 24.11pre671089.d0e1602ddde6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos, nixos-unstable, plasma-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
logs:
```console
~ ❯ zoom ~/Downloads/404-Life_not_found.zblorb

INTERPRETER PANIC - Unable to load font -*-helvetica-medium-r-*-*-14-*-*-*-*-*-*-* or fall back to 8x13 (PC = #ffffffff)


via ❄  impure (shell) 
~ ❯ 
```
