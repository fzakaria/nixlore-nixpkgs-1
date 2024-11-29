From: "ophestra" <ophestra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enchant: fix broken release URL
Date: Fri, 29 Nov 2024 09:53:37 +0000
Message-ID: <360079.rc1863258925@nixpkgs.nixlore.dev>
In-Reply-To: <360079.rc1863214925@nixpkgs.nixlore.dev>
References: <360079@nixpkgs.nixlore.dev> <360079.rc1863214925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360079#discussion_r1863258925
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/enchant/2.x.nix b/pkgs/development/libraries/enchant/2.x.nix
> @@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>  
>    src = fetchurl {

this fetches a release artifact, not the source code, so I followed that, I'm not aware of the reason but I checked the hash to be matching
