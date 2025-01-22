From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lianad: 8.0 -> 9.0
Date: Wed, 22 Jan 2025 09:27:48 +0000
Message-ID: <374476.rc1924986572@nixpkgs.nixlore.dev>
In-Reply-To: <374476.patch.bebf31e4d4b0@nixpkgs.nixlore.dev>
References: <374476@nixpkgs.nixlore.dev> <374476.patch.bebf31e4d4b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374476#discussion_r1924986572
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lianad/package.nix b/pkgs/by-name/li/lianad/package.nix
> @@ -8,19 +8,22 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "lianad";
> -  version = "8.0"; # keep in sync with liana
> +  version = "9.0"; # keep in sync with liana

Wouldn't you need to update liana at the same time?
