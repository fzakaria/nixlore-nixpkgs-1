From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiProlog: 9.1.21 -> 9.2.5
Date: Sun, 07 Jul 2024 14:52:59 +0000
Message-ID: <325280.rc1667710111@nixpkgs.nixlore.dev>
In-Reply-To: <325280.patch.f3851cb7814f@nixpkgs.nixlore.dev>
References: <325280@nixpkgs.nixlore.dev> <325280.patch.f3851cb7814f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325280#discussion_r1667710111
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
> @@ -34,7 +34,8 @@
>  }:
>  
>  let
> -  version = "9.1.21";
> +  # SWI-Prolog stable versions have an even minor number, development versions an uneven minor number.

```suggestion
  # minorVersion is even for stable, odd for unstable
```
