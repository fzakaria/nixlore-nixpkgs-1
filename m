From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tests.cc-wrapper: add atomics test
Date: Wed, 15 Nov 2023 22:20:17 +0000
Message-ID: <267717.rc1394899727@nixpkgs.nixlore.dev>
In-Reply-To: <267717.patch.dabfaef44438@nixpkgs.nixlore.dev>
References: <267717@nixpkgs.nixlore.dev> <267717.patch.dabfaef44438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267717#discussion_r1394899727
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cc-wrapper/default.nix b/pkgs/test/cc-wrapper/default.nix
> @@ -37,6 +38,14 @@ in stdenv.mkDerivation {
>      $CXX -o include-cxxabi ${./include-cxxabi.cc}
>      ${emulator} ./include-cxxabi
>  
> +    # cxx doesn't have libatomics.so

```suggestion
    # cxx doesn't have libatomic.so
```
