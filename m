From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clickhouse: fix macOS build
Date: Tue, 08 Jul 2025 02:18:26 +0000
Message-ID: <422978.rc2191339736@nixpkgs.nixlore.dev>
In-Reply-To: <422978.patch.f8c3bb867ba1@nixpkgs.nixlore.dev>
References: <422978@nixpkgs.nixlore.dev> <422978.patch.f8c3bb867ba1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422978#discussion_r2191339736
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/clickhouse/package.nix b/pkgs/by-name/cl/clickhouse/package.nix
> @@ -113,7 +113,6 @@ llvmPackages_19.stdenv.mkDerivation (finalAttrs: {
>        "-DENABLE_TESTS=OFF"
>        "-DENABLE_DELTA_KERNEL_RS=0"
>        "-DCOMPILER_CACHE=disabled"
> -      "-DENABLE_EMBEDDED_COMPILER=ON"

How does this affect Linux package?
