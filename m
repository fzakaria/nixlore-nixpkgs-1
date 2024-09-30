From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] brasero: rename brasero-original to brasero-unwrapped; rhythmbox: use brasero-unwrapped instead of brasero
Date: Mon, 30 Sep 2024 18:02:24 +0000
Message-ID: <345381.rc1781551003@nixpkgs.nixlore.dev>
In-Reply-To: <345381.patch.504c448b513b@nixpkgs.nixlore.dev>
References: <345381@nixpkgs.nixlore.dev> <345381.patch.504c448b513b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345381#discussion_r1781551003
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4167,9 +4167,9 @@ with pkgs;
>  
>    bozohttpd-minimal = bozohttpd.override { minimal = true; };
>  
> -  brasero-original = lowPrio (callPackage ../tools/cd-dvd/brasero { });
> +  brasero = callPackage ../tools/cd-dvd/brasero { };
>  
> -  brasero = callPackage ../tools/cd-dvd/brasero/wrapper.nix { };
> +  brasero-wrapped = callPackage ../tools/cd-dvd/brasero/wrapper.nix { };

.. and this just brasero. Compare with other examples in nixpkgs, like Firefox and chromium.
