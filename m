From: "ryand56" <ryand56@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: 0.23.2 -> 0.23.3
Date: Fri, 28 Mar 2025 08:02:53 +0000
Message-ID: <393888.rc2018102249@nixpkgs.nixlore.dev>
In-Reply-To: <393888.patch.c8c18f2aa3f8@nixpkgs.nixlore.dev>
References: <393888@nixpkgs.nixlore.dev> <393888.patch.c8c18f2aa3f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393888#discussion_r2018102249
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freetube/package.nix b/pkgs/by-name/fr/freetube/package.nix
> @@ -20,13 +20,13 @@ let
>  in
>  stdenvNoCC.mkDerivation (finalAttrs: {
>    pname = "freetube";
> -  version = "0.23.2";
> +  version = "0.23.3";

Tag hasn't released yet and rev is being used so I would change the version in here, along with the commit message and PR title to `0.23.3-unstable-2025-03-27` as this was the commit date.
