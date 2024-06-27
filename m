From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: refactor
Date: Thu, 27 Jun 2024 13:25:30 +0000
Message-ID: <322653.rc1657138244@nixpkgs.nixlore.dev>
In-Reply-To: <322653.patch.b6ca9759409a@nixpkgs.nixlore.dev>
References: <322653@nixpkgs.nixlore.dev> <322653.patch.b6ca9759409a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322653#discussion_r1657138244
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dosbox-staging/package.nix b/pkgs/by-name/do/dosbox-staging/package.nix
> @@ -89,29 +90,40 @@ stdenv.mkDerivation (finalAttrs: {
>        ]
>      );
>  
> +  outputs = [ "out" "man" ];

Phases order wise, I don't know where to put `outputs`. @SuperSandro2000

My intuition would be to add this just before `passhtru`. But as I said, I'm not sure what's ideal.
