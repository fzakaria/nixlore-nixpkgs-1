From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.relay: 0.7.0 -> 0.10.0
Date: Thu, 30 Jan 2025 22:10:30 +0000
Message-ID: <378124.rc1936361485@nixpkgs.nixlore.dev>
In-Reply-To: <378124.patch.e9a9422e5124@nixpkgs.nixlore.dev>
References: <378124@nixpkgs.nixlore.dev> <378124.patch.e9a9422e5124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378124#discussion_r1936361485
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/relay/default.nix b/pkgs/development/php-packages/relay/default.nix
> @@ -79,17 +74,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      openssl
>      zstd
>      lz4
>    ];
> +  internalDeps = [ php.extensions.session ];
>    installPhase =
>      ''
> -      runHook preInstall

The hooks need to stay.
