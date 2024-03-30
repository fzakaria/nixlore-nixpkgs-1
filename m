From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.cpython: mark broken on non x86_64-linux
Date: Sat, 30 Mar 2024 10:31:36 +0000
Message-ID: <299810.rc1545269297@nixpkgs.nixlore.dev>
In-Reply-To: <299810.patch.e74845b3ee31@nixpkgs.nixlore.dev>
References: <299810@nixpkgs.nixlore.dev> <299810.patch.e74845b3ee31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299810#discussion_r1545269297
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -704,6 +704,7 @@ supported-platforms:
>    bytepatch:                                    [ platforms.x86 ] # due to blake3
>    cpuid:                                        [ platforms.x86 ] # needs to be i386 compatible (IA-32)
>    crc32c:                                       [ platforms.x86 ] # uses x86 intrinsics
> +  cpython:                                      [ platforms.x86 ] # c2hs errors on glibc headers

```suggestion
  cpython:                                      [ platforms.x86 ] # c2hs errors on glibc headers
  crc32c:                                       [ platforms.x86 ] # uses x86 intrinsics
```
