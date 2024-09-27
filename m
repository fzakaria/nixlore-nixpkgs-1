From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: 2024-07-19 -> unstable-2024-09-26
Date: Fri, 27 Sep 2024 00:48:49 +0000
Message-ID: <344478.rc1777885251@nixpkgs.nixlore.dev>
In-Reply-To: <344478.patch.8b432ef8ddfe@nixpkgs.nixlore.dev>
References: <344478@nixpkgs.nixlore.dev> <344478.patch.8b432ef8ddfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344478#discussion_r1777885251
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -590,19 +590,19 @@ in
> [...]
>        };
>        extension = if stdenv.isDarwin then "dylib" else "so";
>        rustPackage = rustPlatform.buildRustPackage {
>          pname = "cord.nvim-rust";
>          inherit version src;
>  
> -        cargoHash = "sha256-6FYf4pHEPxvhKHHPmkjQ40zPxaiypnpDxF8kNH+h+tg=";
> +        cargoHash = "sha256-sRqzgzvhyhLYp8I1E1RGelCRxEFWrhFeW8vtdgYZr6c=";

Hash is meant to be: `sha256-RS+0iLndye4U5eOoHLmwI+yxKAWS3JGHDbOK5jxf14Y=`
