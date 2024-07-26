From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luaPackages.rustaceanvim: 4.25.1 -> 5.0.0
Date: Fri, 26 Jul 2024 12:54:41 +0000
Message-ID: <330157.rc1693022514@nixpkgs.nixlore.dev>
In-Reply-To: <330157.patch.053547aa1153@nixpkgs.nixlore.dev>
References: <330157@nixpkgs.nixlore.dev> <330157.patch.053547aa1153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330157#discussion_r1693022514
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -745,6 +745,16 @@ in
>      };
>    })) {};
>  
> +  rustaceanvim  = prev.rustaceanvim.overrideAttrs(oa: {
> +    doCheck = lua.luaversion == "5.1";

Cool !
