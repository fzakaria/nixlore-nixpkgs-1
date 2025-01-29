From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.corePlugins: init
Date: Wed, 29 Jan 2025 14:34:01 +0000
Message-ID: <377743.rc1934001142@nixpkgs.nixlore.dev>
In-Reply-To: <377743.rc1933943979@nixpkgs.nixlore.dev>
References: <377743@nixpkgs.nixlore.dev> <377743.rc1933943979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377743#discussion_r1934001142
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -125,6 +126,26 @@ let
>    luaPackages = neovim-unwrapped.lua.pkgs;
>  in
>  {
> +  corePlugins = symlinkJoin {
> +    name = "core-neovim-plugins";

Good catch. I have now written "vim".
