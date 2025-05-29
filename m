From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 3.2.6 -> 4.0.2
Date: Thu, 29 May 2025 23:30:09 +0000
Message-ID: <409743.rc2114890439@nixpkgs.nixlore.dev>
In-Reply-To: <409743.rc2102927686@nixpkgs.nixlore.dev>
References: <409743@nixpkgs.nixlore.dev> <409743.rc2102927686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409743#discussion_r2114890439
X-GitHub-Login: commiterate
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

Patch merged. Looks like we wait for 4.0.3 now.
