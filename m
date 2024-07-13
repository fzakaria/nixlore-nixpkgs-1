From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 13 Jul 2024 16:36:53 +0000
Message-ID: <307880.rc1676855297@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.f02b50ba18e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1676855297
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
> @@ -0,0 +1,202 @@
> [...]
> +  python3,
> +  swiftPackages,
> +  xar,
> +  gitUpdater,
> +}:
> +
> +let
> +  # The targetPrefix is prepended to binary names to allow multiple binuntils on the PATH to both be usable.

Typo:
```suggestion
  # The targetPrefix is prepended to binary names to allow multiple binutils on the PATH to both be usable.
```
Is it limited to two, probably is?
```suggestion
  # The targetPrefix is prepended to binary names to allow multiple binuntils on the PATH to all be usable.
```
