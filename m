From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tree-sitter: add wasm feature
Date: Tue, 08 Jul 2025 16:43:44 +0000
Message-ID: <394870.rc2192984685@nixpkgs.nixlore.dev>
In-Reply-To: <394870.rc2192528485@nixpkgs.nixlore.dev>
References: <394870@nixpkgs.nixlore.dev> <394870.rc2192528485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394870#discussion_r2192984685
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
> @@ -111,6 +112,7 @@ stdenv.mkDerivation (
>        # necessary so that nix can handle `UpdateRemotePlugins` for the plugins
>        # it installs. See https://github.com/neovim/neovim/issues/9413.
>        ./system_rplugin_manifest.patch
> +      ./unpin_wasmtime.patch

I think you don't need the `\\` in the `[0-9.]` character class, otherwise LGTM from a cursory glance: making the switch and checking that it still works is the ultimate test.
