From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcxxrt: add static lib to output
Date: Tue, 23 Apr 2024 15:56:26 +0000
Message-ID: <306238.rc1576506383@nixpkgs.nixlore.dev>
In-Reply-To: <306238.rc1576197061@nixpkgs.nixlore.dev>
References: <306238@nixpkgs.nixlore.dev> <306238.rc1576197061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306238#discussion_r1576506383
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libcxxrt/default.nix b/pkgs/development/libraries/libcxxrt/default.nix
> @@ -17,6 +17,7 @@ stdenv.mkDerivation {
>      mkdir -p $out/include $out/lib
>      cp ../src/cxxabi.h $out/include
>      cp lib/libcxxrt${stdenv.hostPlatform.extensions.library} $out/lib
> +    cp lib/libcxxrt.a $out/lib

I'm sorry. I appreciate the work you're doing and did not mean to discourage you.

Agreed that the above isn't an important change; if it's okay with the `libcxxrt` package maintainer, I'm happy with this PR as is.
