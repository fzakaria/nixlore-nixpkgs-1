From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] naja: 0-unstable-2025-01-13 -> 0.1.16; libdwarf-lite: drop
Date: Mon, 16 Jun 2025 12:27:53 +0000
Message-ID: <417226.rc2149893617@nixpkgs.nixlore.dev>
In-Reply-To: <417226.rc2149889786@nixpkgs.nixlore.dev>
References: <417226@nixpkgs.nixlore.dev> <417226.rc2149889786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417226#discussion_r2149893617
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/naja/package.nix b/pkgs/by-name/na/naja/package.nix
> @@ -63,27 +63,26 @@ stdenv.mkDerivation {
> [...]
> -    libdwarf-lite
>      tbb_2021_11
>      python3
>    ];
>  
>    cmakeFlags = [
> -    (lib.cmakeBool "CPPTRACE_USE_EXTERNAL_LIBDWARF" true)
> -    (lib.cmakeBool "CPPTRACE_USE_EXTERNAL_ZSTD" true)

Doesn't look like it: https://github.com/search?q=repo%3Anajaeda%2Fnaja%20cpptrace&type=code

Although this might be a temporary thing.
