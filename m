From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 3.2.6 -> 4.0.2
Date: Thu, 22 May 2025 16:05:41 +0000
Message-ID: <409743.rc2102927686@nixpkgs.nixlore.dev>
In-Reply-To: <409743.patch.e6c27a15ddf4@nixpkgs.nixlore.dev>
References: <409743@nixpkgs.nixlore.dev> <409743.patch.e6c27a15ddf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409743#discussion_r2102927686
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

I think we also need to add `msgpack-c`?

https://github.com/fluent/fluent-bit/pull/9572/files#diff-1e7de1ae2d059d21e1dd75d5812d5a34b0222cef273b7c3a2af62eb747f9d20aR239

https://github.com/fluent/fluent-bit/pull/9572/files#diff-e94692fe8e507abe7758a2c5e63f21f8f620e00341334e1f3a1e51228ced0f34R10
