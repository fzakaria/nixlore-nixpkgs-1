From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: refactor
Date: Thu, 27 Jun 2024 14:12:34 +0000
Message-ID: <322653.rc1657217501@nixpkgs.nixlore.dev>
In-Reply-To: <322653.rc1657138244@nixpkgs.nixlore.dev>
References: <322653@nixpkgs.nixlore.dev> <322653.rc1657138244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322653#discussion_r1657217501
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -89,29 +90,40 @@ stdenv.mkDerivation (finalAttrs: {
>        ]
>      );
>  
> +  outputs = [ "out" "man" ];

I am more or less following nixpkgs-hammering. Complex attributes (in the sense of "composed by other attributes" - lists, sets &c.) come first.

maybe right after src?
