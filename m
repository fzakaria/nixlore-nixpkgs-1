From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harper: 0.15.0 -> 0.16.0
Date: Thu, 16 Jan 2025 05:16:24 +0000
Message-ID: <374164.rc1917763827@nixpkgs.nixlore.dev>
In-Reply-To: <374164.patch.c0d94a364ed4@nixpkgs.nixlore.dev>
References: <374164@nixpkgs.nixlore.dev> <374164.patch.c0d94a364ed4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374164#discussion_r1917763827
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/harper/package.nix b/pkgs/by-name/ha/harper/package.nix
> @@ -6,16 +6,16 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "harper";
> -  version = "0.15.0";
> +  version = "0.16.0";
>  
>    src = fetchFromGitHub {
>      owner = "elijah-potter";

We should probably change the owner and `meta` to point at the new repository (Elijah moved the repo under the Automattic organization)
