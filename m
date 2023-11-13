From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmo-rtl-sdr: init at 2.0.1
Date: Mon, 13 Nov 2023 09:51:19 +0000
Message-ID: <266592.rc1390856281@nixpkgs.nixlore.dev>
In-Reply-To: <266592.r1726905144@nixpkgs.nixlore.dev>
References: <266592@nixpkgs.nixlore.dev> <266592.r1726905144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266592#discussion_r1390856281
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -34533,6 +34533,8 @@ with pkgs;
>  
>    osmo = callPackage ../applications/office/osmo { };
>  
> +  osmo-rtl-sdr = callPackage ../by-name/os/osmo-rtl-sdr/package.nix { };

You still need to remove this line. The point of `pkgs/by-name` is to de-clutter `all-packages.nix`. 
See https://github.com/NixOS/rfcs/blob/master/rfcs/0140-simple-package-paths.md
