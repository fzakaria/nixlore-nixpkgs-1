From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: fix build by adding openssl.dev to buildInputs
Date: Mon, 07 Jul 2025 17:47:46 +0000
Message-ID: <423191.rc2190718576@nixpkgs.nixlore.dev>
In-Reply-To: <423191.rc2190594562@nixpkgs.nixlore.dev>
References: <423191@nixpkgs.nixlore.dev> <423191.rc2190594562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423191#discussion_r2190718576
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex/package.nix b/pkgs/by-name/co/codex/package.nix
> @@ -27,6 +27,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      pkg-config
>      openssl
>    ];
> +  buildInputs = [
> +    openssl.dev
> +  ];

I'm curious why the CI builds passed for this PR (https://github.com/NixOS/nixpkgs/pull/418238). Could there be an issue with the build validation?
