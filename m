From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.xslt: fix build
Date: Fri, 01 Mar 2024 23:21:25 +0000
Message-ID: <292329.rc1509663807@nixpkgs.nixlore.dev>
In-Reply-To: <292329.patch.27f854e7e595@nixpkgs.nixlore.dev>
References: <292329@nixpkgs.nixlore.dev> <292329.patch.27f854e7e595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292329#discussion_r1509663807
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1317,6 +1317,12 @@ let
>        ];
>      });
>  
> +    xslt = old.xslt.overrideAttrs (attrs: {

Nice one
