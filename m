From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-install: clear executable cache after entering chroot
Date: Sat, 14 Dec 2024 09:30:08 +0000
Message-ID: <355269.c2543023094@nixpkgs.nixlore.dev>
In-Reply-To: <355269@nixpkgs.nixlore.dev>
References: <355269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355269#issuecomment-2543023094
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using
>
> ```nix
>     overlays = [
>       # <https://github.com/NixOS/nixpkgs/pull/355269>
>       (final: super: {
>         nixos-install = super.nixos-install.overrideAttrs (old: {
>           patches = old.patches or [ ] ++ [ ../patches/nixos-install-no-coreutils-caching.patch ];
>         });
>       })
>     ];
> ```
>
> with the most recent `nixpkgs-unstable` did not work.
>
> I took the patch from https://github.com/NixOS/nixpkgs/pull/355269.patch
>
> I may have done something wrong, but I'm unsure what if so

can you see the patch getting applied (in the build output)?
