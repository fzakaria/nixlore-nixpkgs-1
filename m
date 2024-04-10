From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: rework fixup phase
Date: Wed, 10 Apr 2024 18:43:48 +0000
Message-ID: <303176.rc1559911109@nixpkgs.nixlore.dev>
In-Reply-To: <303176.patch.7f4a7ff7ed3a@nixpkgs.nixlore.dev>
References: <303176@nixpkgs.nixlore.dev> <303176.patch.7f4a7ff7ed3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303176#discussion_r1559911109
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -196,6 +199,7 @@ let
>      # maybe we could reestablish dependency checking via passing --rock-trees
>  
>      nix_debug "ROCKSPEC $rockspecFilename"
> +    # deps-mode=all tells luarocks to use every configured rocks_trees

question: this looks like it's left over from something else?
