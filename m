From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cue2pops: modernize derivation; add missing license & update to `0-unstable-2023-01-15`
Date: Mon, 08 Jul 2024 13:47:58 +0000
Message-ID: <325547.rc1668670967@nixpkgs.nixlore.dev>
In-Reply-To: <325547.patch.4f4550011445@nixpkgs.nixlore.dev>
References: <325547@nixpkgs.nixlore.dev> <325547.patch.4f4550011445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325547#discussion_r1668670967
X-GitHub-Login: emilazy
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

Is this `0-` thing a new convention? I haven’t seen it before (but I was absent for quite a while).
