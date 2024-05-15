From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] expect: Fix compilation on FreeBSD
Date: Wed, 15 May 2024 08:56:18 +0000
Message-ID: <311770.rc1601233331@nixpkgs.nixlore.dev>
In-Reply-To: <311770.patch.77ff1492aad9@nixpkgs.nixlore.dev>
References: <311770@nixpkgs.nixlore.dev> <311770.patch.77ff1492aad9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311770#discussion_r1601233331
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/expect/default.nix b/pkgs/tools/misc/expect/default.nix
> @@ -29,12 +30,17 @@ tcl.mkTclDerivation rec {
>      })
>      # Include `sys/ioctl.h` and `util.h` on Darwin, which are required for `ioctl` and `openpty`.
>      ./fix-darwin-clang16.patch

```suggestion
    ./fix-bsd-clang16.patch
```
