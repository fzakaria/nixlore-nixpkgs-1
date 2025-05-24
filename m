From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-bit: 3.2.6 -> 4.0.2
Date: Sat, 24 May 2025 08:23:51 +0000
Message-ID: <409743.rc2105757166@nixpkgs.nixlore.dev>
In-Reply-To: <409743.rc2102370482@nixpkgs.nixlore.dev>
References: <409743@nixpkgs.nixlore.dev> <409743.rc2102370482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409743#discussion_r2105757166
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluent-bit/package.nix b/pkgs/by-name/fl/fluent-bit/package.nix
> @@ -72,19 +70,15 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        arrow-glib
>        c-ares
> -      # Needed by rdkafka.
> -      curl
>        jemalloc
>        libbacktrace
> -      libnghttp2
> +      libnghttp2.dev

Oh yeh. Good point
