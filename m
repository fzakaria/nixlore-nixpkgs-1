From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghcjs: remove at 8.10.7
Date: Tue, 15 Jul 2025 08:43:03 +0000
Message-ID: <422342.rc2206861234@nixpkgs.nixlore.dev>
In-Reply-To: <422342.rc2192808195@nixpkgs.nixlore.dev>
References: <422342@nixpkgs.nixlore.dev> <422342.rc2192808195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422342#discussion_r2206861234
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/with-packages-wrapper.nix b/pkgs/development/haskell-modules/with-packages-wrapper.nix
> @@ -137,39 +130,37 @@ else
> [...]
> -            # $dynamicLinksDir
> -            cp $f $f-tmp
> -            rm $f
> -            sed "N;s,dynamic-library-dirs:\s*.*\n,dynamic-library-dirs: $dynamicLinksDir\n," $f-tmp > $f
> -            rm $f-tmp
> -          done
> -        ''
> -      )

Yes. This is also visible if you use `git diff -b` or check the ignore whitespace tickbox on GitHub.
