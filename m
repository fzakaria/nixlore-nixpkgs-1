From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: add missing `x2t.js`
Date: Sun, 15 Dec 2024 11:05:32 +0000
Message-ID: <365126.rc1885663630@nixpkgs.nixlore.dev>
In-Reply-To: <365126.rc1885061241@nixpkgs.nixlore.dev>
References: <365126@nixpkgs.nixlore.dev> <365126.rc1885061241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365126#discussion_r1885663630
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptpad/package.nix b/pkgs/by-name/cr/cryptpad/package.nix
> @@ -59,6 +61,17 @@ let
>      }
>    ];
>  
> +  x2t_version = "v7.3+1";
> +  x2t = fetchurl {

Ultimately it's (fetchzip and copy) or (fetchurl and unzip), both are two steps so I don't have any strong feeling here (fetchurl and unzip is actually slightly more efficient if you consider the build process, but not enough to matter anyway and I can agree with fetchzip+copy looking simpler)

Either way it's not my PR, you probably meant to ask @jfly -- letting him reply :)
