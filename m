From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmc: 6.0.1 -> 6.4.0
Date: Sat, 16 Nov 2024 15:20:34 +0000
Message-ID: <355122.rc1844996638@nixpkgs.nixlore.dev>
In-Reply-To: <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
References: <355122@nixpkgs.nixlore.dev> <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355122#discussion_r1844996638
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
> @@ -60,29 +95,36 @@ stdenv.mkDerivation rec {
> [...]
> +  meta = {
>      description = "CBMC is a Bounded Model Checker for C and C++ programs";
>      homepage = "http://www.cprover.org/cbmc/";
> -    license = licenses.bsdOriginal;
> -    maintainers = with maintainers; [ jiegec ];
> -    platforms = platforms.unix;
> -    # error: no member named 'aligned_alloc' in the global namespace
> -    broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64;

It still does not compile on amd64 darwin.
