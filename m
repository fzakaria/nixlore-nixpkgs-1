From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptpad: add missing `x2t.js`
Date: Sun, 15 Dec 2024 07:56:30 +0000
Message-ID: <365126.rc1885542682@nixpkgs.nixlore.dev>
In-Reply-To: <365126.rc1885061241@nixpkgs.nixlore.dev>
References: <365126@nixpkgs.nixlore.dev> <365126.rc1885061241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365126#discussion_r1885542682
X-GitHub-Login: drupol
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

@martinetd can we address this before merging ?
