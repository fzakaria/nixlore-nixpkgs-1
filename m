From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-files: unstable-2024-02-28 -> 0-unstable-2024-06-10
Date: Tue, 11 Jun 2024 13:42:03 +0000
Message-ID: <319065.rc1634916360@nixpkgs.nixlore.dev>
In-Reply-To: <319065.rc1634913861@nixpkgs.nixlore.dev>
References: <319065@nixpkgs.nixlore.dev> <319065.rc1634913861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319065#discussion_r1634916360
X-GitHub-Login: ahoneybun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-files/package.nix b/pkgs/by-name/co/cosmic-files/package.nix
> @@ -13,7 +13,7 @@
>  
>  rustPlatform.buildRustPackage rec {
>    pname = "cosmic-files";
> -  version = "unstable-2024-02-28";
> +  version = "master";

Is that a new thing? I thought it was based on the version from the application's branch?
