From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: 0.0.28-15409-fd6829f75 -> 0.0.29-15726-ebf48800e
Date: Thu, 23 Nov 2023 11:31:47 +0000
Message-ID: <269237.rc1403255233@nixpkgs.nixlore.dev>
In-Reply-To: <269237.rc1403227272@nixpkgs.nixlore.dev>
References: <269237@nixpkgs.nixlore.dev> <269237.rc1403227272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269237#discussion_r1403255233
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
> @@ -34,10 +31,12 @@
>  
>  let
>    # Keep these separate so the update script can regex them
> -  rpcs3GitVersion = "15409-fd6829f75";
> -  rpcs3Version = "0.0.28-15409-fd6829f75";
> -  rpcs3Revision = "fd6829f7576da07e3bb90de8821834d3ce44610c";
> -  rpcs3Hash = "sha256-I/CYDE7te8xxKjTyH1Mb45uemya5Sfjb96MQWlkFAbk=";
> +  rpcs3GitVersion = "15726-ebf48800e";

Not a good idea, it's like this deliberately to make it easy for the update script.
Also r-ryantm needs a hard-coded version string otherwise it'll reject the update.
