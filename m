From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alacritty-theme: unstable-2024-03-06 -> yaml-unstable-2024-04-24
Date: Sun, 21 Apr 2024 00:14:54 +0000
Message-ID: <297474.rc1573466687@nixpkgs.nixlore.dev>
In-Reply-To: <297474.patch.0d64e313be08@nixpkgs.nixlore.dev>
References: <297474@nixpkgs.nixlore.dev> <297474.patch.0d64e313be08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297474#discussion_r1573466687
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/alacritty-theme/default.nix b/pkgs/data/themes/alacritty-theme/default.nix
> @@ -6,13 +6,13 @@
>  
>  stdenvNoCC.mkDerivation (self: {
>    name = "alacritty-theme";
> -  version = "unstable-2024-03-06";
> +  version = "yaml-unstable-2024-04-07";

the last tagged version should not be `yaml`...
