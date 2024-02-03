From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hare: unstable-2023-11-27 -> 0-unstable-2024-02-01
Date: Sat, 03 Feb 2024 20:13:35 +0000
Message-ID: <285932.rc1477121605@nixpkgs.nixlore.dev>
In-Reply-To: <285932.patch.7b9a168c3504@nixpkgs.nixlore.dev>
References: <285932@nixpkgs.nixlore.dev> <285932.patch.7b9a168c3504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285932#discussion_r1477121605
X-GitHub-Login: kirillrdy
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

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming

> The version attribute must start with a digit

> If a project has no suitable preceding releases - e.g., no versions at all, or an incompatible versioning / tagging schema - then the latest upstream version in the above schema should be 0
