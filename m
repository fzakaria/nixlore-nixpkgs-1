From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 3.2.6 -> 4.0.2
Date: Tue, 27 May 2025 01:32:20 +0000
Message-ID: <409743.rc2107986396@nixpkgs.nixlore.dev>
In-Reply-To: <409743.patch.e6c27a15ddf4@nixpkgs.nixlore.dev>
References: <409743@nixpkgs.nixlore.dev> <409743.patch.e6c27a15ddf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409743#discussion_r2107986396
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -72,19 +64,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        c-ares
> -      # Needed by rdkafka.
> -      curl
>        jemalloc
>        libbacktrace
> -      libnghttp2
> +      nghttp2.dev
> +      msgpack-c

Nit: Sort collection elements in lexical order.
