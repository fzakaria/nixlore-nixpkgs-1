From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] mesa: 24.3.4 -> 25.0.1
Date: Fri, 21 Feb 2025 13:37:48 +0000
Message-ID: <383432.rc1965489912@nixpkgs.nixlore.dev>
In-Reply-To: <383432.rc1962311203@nixpkgs.nixlore.dev>
References: <383432@nixpkgs.nixlore.dev> <383432.rc1962311203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383432#discussion_r1965489912
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
> @@ -227,6 +224,7 @@ in stdenv.mkDerivation {
>    ] ++ lib.optionals needNativeCLC [
>      (lib.mesonOption "intel-clc" "system")

Fixed.
