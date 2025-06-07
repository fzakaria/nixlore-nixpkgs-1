From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediaelch: move to by-name and clean up
Date: Sat, 07 Jun 2025 07:37:15 +0000
Message-ID: <414670.rc2133575276@nixpkgs.nixlore.dev>
In-Reply-To: <414670.patch.c47a37d00bfc@nixpkgs.nixlore.dev>
References: <414670@nixpkgs.nixlore.dev> <414670.patch.c47a37d00bfc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414670#discussion_r2133575276
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mediaelch/package.nix b/pkgs/by-name/me/mediaelch/package.nix
> @@ -47,36 +52,31 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
>    # libmediainfo.so.0 is loaded dynamically
>    qtWrapperArgs = [
>      "--prefix LD_LIBRARY_PATH : ${libmediainfo}/lib"
>    ];
>  
> +  doCheck = true;

```
Running phase: checkPhase
check flags: SHELL=/nix/store/xy4jjgw87sbgwylm5kn047d9gkbhsr9x-bash-5.2p37/bin/bash VERBOSE=y test
Running tests...
/nix/store/wphngc22a7aphbp5pi5jqmqlsqmisgn5-cmake-3.31.6/bin/ctest --force-new-ctest-process 
Test project /build/source/build
No tests were found!!!
```
