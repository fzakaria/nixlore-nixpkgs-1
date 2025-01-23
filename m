From: "dunxen" <dunxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lianad: 8.0 -> 9.0
Date: Thu, 23 Jan 2025 05:02:22 +0000
Message-ID: <374476.rc1926364812@nixpkgs.nixlore.dev>
In-Reply-To: <374476.rc1924986572@nixpkgs.nixlore.dev>
References: <374476@nixpkgs.nixlore.dev> <374476.rc1924986572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374476#discussion_r1926364812
X-GitHub-Login: dunxen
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

Thanks, yeah apologies it's not super clear. I'll look at making the comment clearer in a future version bump.
