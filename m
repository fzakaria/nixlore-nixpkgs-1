From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vim*: organize
Date: Mon, 24 Mar 2025 21:58:42 +0000
Message-ID: <392471.rc2010981586@nixpkgs.nixlore.dev>
In-Reply-To: <392471.rc2009392147@nixpkgs.nixlore.dev>
References: <392471@nixpkgs.nixlore.dev> <392471.rc2009392147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392471#discussion_r2010981586
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix b/pkgs/applications/editors/vim/plugins/luaPackagePlugins.nix
> @@ -0,0 +1,48 @@
> [...]
> +  buildNeovimPlugin,
> +  neovim-unwrapped,
> +}:
> +let
> +  luaPackages = neovim-unwrapped.lua.pkgs;
> +in
> +self: super:
> +(

Looks like this was reverted by mistake last force-push?
