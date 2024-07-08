From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cue2pops: modernize derivation; add missing license & update to `0-unstable-2023-01-15`
Date: Mon, 08 Jul 2024 16:34:50 +0000
Message-ID: <325547.rc1668952929@nixpkgs.nixlore.dev>
In-Reply-To: <325547.rc1668670967@nixpkgs.nixlore.dev>
References: <325547@nixpkgs.nixlore.dev> <325547.rc1668670967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325547#discussion_r1668952929
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/cue2pops/default.nix b/pkgs/tools/cd-dvd/cue2pops/default.nix
> @@ -5,29 +5,30 @@
>  
>  stdenv.mkDerivation {
>    pname = "cue2pops";
> -  version = "unstable-2018-01-04";
> +  version = "0-unstable-2023-01-15";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming
