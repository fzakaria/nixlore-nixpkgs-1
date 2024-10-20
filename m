From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ponyc: 0.54.0 -> 0.58.6; pony-corral: 0.8.0 -> 0.8.1
Date: Sun, 20 Oct 2024 08:51:09 +0000
Message-ID: <349902.rc1807732811@nixpkgs.nixlore.dev>
In-Reply-To: <349902.patch.debd6458f7cc@nixpkgs.nixlore.dev>
References: <349902@nixpkgs.nixlore.dev> <349902.patch.debd6458f7cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349902#discussion_r1807732811
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ponyc/default.nix b/pkgs/development/compilers/ponyc/default.nix
> @@ -79,8 +91,8 @@ stdenv.mkDerivation (rec {
>  
>      # Replace downloads with local copies.
>      substituteInPlace lib/CMakeLists.txt \
> -        --replace-fail "https://github.com/google/benchmark/archive/v${benchmarkRev}.tar.gz" "$NIX_BUILD_TOP/deps/benchmark-${benchmarkRev}.tar" \
> -        --replace-fail "https://github.com/google/googletest/archive/release-${googletestRev}.tar.gz" "$NIX_BUILD_TOP/deps/googletest-${googletestRev}.tar"

Removed curlies since they are not necessary here
