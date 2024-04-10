From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLuarocksPackage: rework fixup phase
Date: Wed, 10 Apr 2024 20:21:20 +0000
Message-ID: <303176.rc1560013532@nixpkgs.nixlore.dev>
In-Reply-To: <303176.rc1559911109@nixpkgs.nixlore.dev>
References: <303176@nixpkgs.nixlore.dev> <303176.rc1559911109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303176#discussion_r1560013532
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/build-luarocks-package.nix b/pkgs/development/interpreters/lua-5/build-luarocks-package.nix
> @@ -196,6 +199,7 @@ let
>      # maybe we could reestablish dependency checking via passing --rock-trees
>  
>      nix_debug "ROCKSPEC $rockspecFilename"
> +    # deps-mode=all tells luarocks to use every configured rocks_trees

I sneaked that in since I thought it would be helpful for contributors. True it's unrelated I can push it in a different PR but it seemed hartless and it goes to staging so rebuilds are not an issue. Rest of PR triggers rebuild too.
