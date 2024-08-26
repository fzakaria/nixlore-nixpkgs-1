From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rathole: 0.5.0 -> 0.5.0-unstable-2024-06-06
Date: Mon, 26 Aug 2024 16:42:15 +0000
Message-ID: <337095.rc1731510939@nixpkgs.nixlore.dev>
In-Reply-To: <337095.patch.7fcb06ad6d3d@nixpkgs.nixlore.dev>
References: <337095@nixpkgs.nixlore.dev> <337095.patch.7fcb06ad6d3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337095#discussion_r1731510939
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rathole/package.nix b/pkgs/by-name/ra/rathole/package.nix
> @@ -30,18 +30,20 @@ rustPlatform.buildRustPackage rec {
>  
>    __darwinAllowLocalNetworking = true;
>  
> -  doCheck = false; # https://github.com/rapiz1/rathole/issues/222
> +  doCheck = true;

This is the default.
