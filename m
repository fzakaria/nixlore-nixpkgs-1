From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloomeetunes: init at 2.10.9
Date: Wed, 11 Dec 2024 17:56:15 +0000
Message-ID: <360306.rc1880660591@nixpkgs.nixlore.dev>
In-Reply-To: <360306.patch.1b376d5f6757@nixpkgs.nixlore.dev>
References: <360306@nixpkgs.nixlore.dev> <360306.patch.1b376d5f6757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360306#discussion_r1880660591
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bl/bloomeetunes/package.nix b/pkgs/by-name/bl/bloomeetunes/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +flutter324.buildFlutterApplication rec {
> +  pname = "bloomeetunes";
> +  version = "2.10.9";
> +
> +  src = fetchFromGitHub {
> +    owner = "HemantKArya";
> +    repo = "BloomeeTunes";
> +    rev = "f1fc3d83638b97f2f3cadc7be411306f7a07e19c";

We want to fetch the tag
