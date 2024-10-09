From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tomato-c:_2023-8-21_=E2=86=92_2024-4-19?=
Date: Wed, 09 Oct 2024 00:32:29 +0000
Message-ID: <347360.rc1792647230@nixpkgs.nixlore.dev>
In-Reply-To: <347360.patch.304eea6256d6@nixpkgs.nixlore.dev>
References: <347360@nixpkgs.nixlore.dev> <347360.patch.304eea6256d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347360#discussion_r1792647230
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomato-c/package.nix b/pkgs/by-name/to/tomato-c/package.nix
> @@ -1,39 +1,29 @@
> [...]
> +  ncurses,
> +  pkg-config,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "tomato-c";
> -  version = "unstable-2023-08-21";
> +  version = "unstable-2024-04-19";

```suggestion
  version = "0-unstable-2024-04-19";
```
