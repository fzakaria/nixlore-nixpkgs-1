From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] {edencommon,fb303,fbthrift,fizz,folly,mvfst,wangle,watchman}: 2024.01.22.00 -> 2024.03.11.00
Date: Wed, 13 Mar 2024 23:01:44 +0000
Message-ID: <295662.rc1524009282@nixpkgs.nixlore.dev>
In-Reply-To: <295662.rc1523974518@nixpkgs.nixlore.dev>
References: <295662@nixpkgs.nixlore.dev> <295662.rc1523974518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295662#discussion_r1524009282
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
> @@ -26,13 +26,13 @@
>  
>  stdenv.mkDerivation rec {

Oh come to think, because this is cmake-based you can just add the `-DCMAKE_OSX_DEPLOYMENT_TARGET=10.13` cmake flag instead.
