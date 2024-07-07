From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiProlog: 9.1.21 -> 9.2.5
Date: Sun, 07 Jul 2024 14:57:56 +0000
Message-ID: <325280.rc1667711080@nixpkgs.nixlore.dev>
In-Reply-To: <325280.patch.f3851cb7814f@nixpkgs.nixlore.dev>
References: <325280@nixpkgs.nixlore.dev> <325280.patch.f3851cb7814f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325280#discussion_r1667711080
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
> @@ -43,11 +44,14 @@ stdenv.mkDerivation {
>    pname = "swi-prolog";
>    inherit version;
>  
> +  # SWI-Prolog has two repositories, swipl and swipl-devel.
> +  # swipl is where stable is tracked, and where fixes are backported
> +  # to. swipl-devel is where the latest development is taking place.

```suggestion
  # SWI-Prolog has two repositories: swipl and swipl-devel.
  # - `swipl`, which tracks stable releases and backports
  # - `swipl-devel` which tracks continuous development
```
