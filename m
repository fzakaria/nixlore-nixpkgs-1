From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: hide more deprecated stuff if allowAliases is false
Date: Sat, 09 Nov 2024 13:08:00 +0000
Message-ID: <354709.rc1835357956@nixpkgs.nixlore.dev>
In-Reply-To: <354709.patch.2e2c7f54fd44@nixpkgs.nixlore.dev>
References: <354709@nixpkgs.nixlore.dev> <354709.patch.2e2c7f54fd44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354709#discussion_r1835357956
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -236,5 +237,6 @@ in
>    inherit normalizePlugins normalizedPluginsToVimPackage;
>  
>    inherit buildNeovimPlugin;
> +} // lib.optionalAttrs config.allowAliases {

fine by me. How did you find it  ? I intend to remove it altogether after 24.11 if no one objects.
