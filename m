From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim: make the derivation more composable
Date: Sun, 06 Oct 2024 23:00:55 +0000
Message-ID: <344541.rc1789288602@nixpkgs.nixlore.dev>
In-Reply-To: <344541.rc1788502235@nixpkgs.nixlore.dev>
References: <344541@nixpkgs.nixlore.dev> <344541.rc1788502235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344541#discussion_r1789288602
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
> @@ -13,46 +13,11 @@
> [...]
> -  makeNeovimConfig =
> -    { withPython3 ? true
> -    /* the function you would have passed to python3.withPackages */
> -    , extraPython3Packages ? (_: [ ])
> -    , withNodeJs ? false
> -    , withRuby ? true
> -    /* the function you would have passed to lua.withPackages */
> -    , extraLuaPackages ? (_: [ ])

if you could trigger the nnixvim job again, hopefully it is now fixed.
