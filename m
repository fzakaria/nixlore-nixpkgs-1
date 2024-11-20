From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] teal-language-server: dev-1 -> 0.0.5.1
Date: Wed, 20 Nov 2024 14:00:54 +0000
Message-ID: <356677.rc1850370711@nixpkgs.nixlore.dev>
In-Reply-To: <356677.patch.0967e2f2c518@nixpkgs.nixlore.dev>
References: <356677@nixpkgs.nixlore.dev> <356677.patch.0967e2f2c518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356677#discussion_r1850370711
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
> @@ -855,6 +855,12 @@ in
>      ];
>    });
>  
> +  tl = prev.tl.overrideAttrs (_: {

you can now do `overrideAttrs({` without the `_:`
