From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-staging: refactor
Date: Fri, 28 Jun 2024 12:30:18 +0000
Message-ID: <322653.rc1658671661@nixpkgs.nixlore.dev>
In-Reply-To: <322653.rc1657138244@nixpkgs.nixlore.dev>
References: <322653@nixpkgs.nixlore.dev> <322653.rc1657138244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322653#discussion_r1658671661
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

As we don't know the answer, let's leave it as it is.
