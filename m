From: "redyf" <redyf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.cord-nvim: 2024-07-19 -> unstable-2024-09-26
Date: Fri, 27 Sep 2024 01:09:55 +0000
Message-ID: <344478.rc1777894637@nixpkgs.nixlore.dev>
In-Reply-To: <344478.rc1777885251@nixpkgs.nixlore.dev>
References: <344478@nixpkgs.nixlore.dev> <344478.rc1777885251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344478#discussion_r1777894637
X-GitHub-Login: redyf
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

Latest shows: ```sha256-YlTmkyEo1ZsBd3fMMFpkWWfWt7CfUP1BI2G/G5UtUwg=``` for me. I'll update it, thanks for pointing it out.
