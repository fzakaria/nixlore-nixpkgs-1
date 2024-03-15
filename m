From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] espanso: 2.1.8 -> 2.2.1
Date: Fri, 15 Mar 2024 02:48:23 +0000
Message-ID: <291484.rc1525695588@nixpkgs.nixlore.dev>
In-Reply-To: <291484.rc1525692891@nixpkgs.nixlore.dev>
References: <291484@nixpkgs.nixlore.dev> <291484.rc1525692891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291484#discussion_r1525695588
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/espanso/default.nix b/pkgs/applications/office/espanso/default.nix
> @@ -55,10 +55,6 @@ rustPlatform.buildRustPackage rec {
>      };
>    };
>  
> -  cargoPatches = lib.optionals stdenv.isDarwin [

```
>   ld: framework not found System
       >   clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
       >   make[1]: *** [Makefile:117: wxrc] Error 1
```
