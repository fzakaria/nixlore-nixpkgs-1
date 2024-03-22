From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotube: use `makeBinaryWrapper`
Date: Fri, 22 Mar 2024 10:08:05 +0000
Message-ID: <297790.rc1535342984@nixpkgs.nixlore.dev>
In-Reply-To: <297790.patch.7b058b7d0e9b@nixpkgs.nixlore.dev>
References: <297790@nixpkgs.nixlore.dev> <297790.patch.7b058b7d0e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297790#discussion_r1535342984
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotube/package.nix b/pkgs/by-name/sp/spotube/package.nix
> @@ -51,13 +51,13 @@ let
>  
>      sourceRoot = ".";
>  
> -    nativeBuildInputs = [ undmg ];
> +    nativeBuildInputs = [ undmg wrapGAppsHook ];

Why is this added ?
