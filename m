From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] maven: stop overwriting maven to change jdk, use headless jdk to avoid GUI dependencies
Date: Mon, 15 Jul 2024 13:14:00 +0000
Message-ID: <326566.rc1677809614@nixpkgs.nixlore.dev>
In-Reply-To: <326566.rc1676023487@nixpkgs.nixlore.dev>
References: <326566@nixpkgs.nixlore.dev> <326566.rc1676023487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326566#discussion_r1677809614
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maven/package.nix b/pkgs/by-name/ma/maven/package.nix
> @@ -2,13 +2,13 @@
>    lib,
>    callPackage,
>    fetchurl,
> -  jdk,
> +  jdk_headless,

It is still pretty unecessary if the fix is this easy [`ab554a9` (#326566)](https://github.com/NixOS/nixpkgs/pull/326566/commits/ab554a96a01e6aaaf90f1c36067d60ed2c978a2c)

I tested this with tika and that resulted in the same hash.
