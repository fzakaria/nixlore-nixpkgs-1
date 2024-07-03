From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spades: mark broken for darwin
Date: Wed, 03 Jul 2024 22:45:42 +0000
Message-ID: <324428.rc1664886697@nixpkgs.nixlore.dev>
In-Reply-To: <324428.rc1664881814@nixpkgs.nixlore.dev>
References: <324428@nixpkgs.nixlore.dev> <324428.rc1664881814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324428#discussion_r1664886697
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spades/package.nix b/pkgs/by-name/sp/spades/package.nix
> @@ -69,6 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
>        "x86_64-darwin"
>      ];
>      maintainers = with lib.maintainers; [ bzizou ];
> -    broken = stdenv.hostPlatform.isMusl;
> +    broken = stdenv.hostPlatform.isMusl && stdenv.isDarwin;

That's why we have to rest well.
