From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.tree-sitter-norg: init at 0.2.4-1
Date: Thu, 09 May 2024 13:30:27 +0000
Message-ID: <309935.rc1595456658@nixpkgs.nixlore.dev>
In-Reply-To: <309935.patch.2bee49aff724@nixpkgs.nixlore.dev>
References: <309935@nixpkgs.nixlore.dev> <309935.patch.2bee49aff724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309935#discussion_r1595456658
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -725,6 +727,20 @@ in
>  
>    });
>  
> +  tree-sitter-norg = prev.tree-sitter-norg.overrideAttrs (oa: {
> +    nativeBuildInputs = let
> +      # HACK: luarocks-nix doesn't pick up rockspec build dependencies,

it will after staging-next is merged
