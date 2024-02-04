From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-11-27 -> 0-unstable-2024-02-01
Date: Sun, 04 Feb 2024 23:14:59 +0000
Message-ID: <285932.rc1477475569@nixpkgs.nixlore.dev>
In-Reply-To: <285932.rc1477121605@nixpkgs.nixlore.dev>
References: <285932@nixpkgs.nixlore.dev> <285932.rc1477121605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285932#discussion_r1477475569
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
> @@ -60,15 +60,15 @@ let
>  in
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "hare";
> -  version = "unstable-2023-11-27";
> +  version = "unstable-2024-02-01";

Fixed versioning schema.
