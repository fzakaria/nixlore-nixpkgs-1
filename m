From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex: fix build by adding openssl.dev to buildInputs
Date: Tue, 08 Jul 2025 02:07:19 +0000
Message-ID: <423191.rc2191329666@nixpkgs.nixlore.dev>
In-Reply-To: <423191.rc2190594562@nixpkgs.nixlore.dev>
References: <423191@nixpkgs.nixlore.dev> <423191.rc2190594562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423191#discussion_r2191329666
X-GitHub-Login: Aleksanaa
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

No, it didn't pass. Just they overlooked it.
