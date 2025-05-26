From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 3.2.6 -> 4.0.2
Date: Mon, 26 May 2025 19:02:12 +0000
Message-ID: <409743.rc2107755066@nixpkgs.nixlore.dev>
In-Reply-To: <409743.rc2102927686@nixpkgs.nixlore.dev>
References: <409743@nixpkgs.nixlore.dev> <409743.rc2102927686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409743#discussion_r2107755066
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -72,19 +70,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        openssl
>        rdkafka
> -      # Needed by rdkafka.
> -      zlib
> -      # Needed by rdkafka.
> +      sqlite.dev
>        zstd
>      ]

Ran into an upstream bug but sent a PR with a patch https://github.com/fluent/fluent-bit/pull/10387
