From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audio-recorder: 2.1.3 -> 3.3.4
Date: Fri, 09 May 2025 06:47:47 +0000
Message-ID: <399000.rc2081041383@nixpkgs.nixlore.dev>
In-Reply-To: <399000.patch.1d2790d7e9a6@nixpkgs.nixlore.dev>
References: <399000@nixpkgs.nixlore.dev> <399000.patch.1d2790d7e9a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399000#discussion_r2081041383
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audio-recorder/package.nix b/pkgs/by-name/au/audio-recorder/package.nix
> @@ -15,14 +15,14 @@
> [...]
> -  version = "2.1.3";
> +  version = "3.3.4";
>  
>    src = fetchurl {
> -    name = "${pname}-${version}.tar.gz";
> -    url = "${meta.homepage}/+archive/ubuntu/ppa/+files/audio-recorder_${version}%7Ebionic.tar.gz";
> -    sha256 = "160pnmnmc9zwzyclsci3w1qwlgxkfx1y3x5ck6i587w78570an1r";
> +    name = "${finalAttrs.pname}-${finalAttrs.version}.tar.gz";

We shouldn't reuse pname and meta information here.
