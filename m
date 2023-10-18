From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] thorium-browser: init at 117.0.5938.157
Date: Wed, 18 Oct 2023 20:10:00 +0000
Message-ID: <261718.rc1364480042@nixpkgs.nixlore.dev>
In-Reply-To: <261718.r1686053862@nixpkgs.nixlore.dev>
References: <261718@nixpkgs.nixlore.dev> <261718.r1686053862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261718#discussion_r1364480042
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -13852,6 +13852,8 @@ with pkgs;
>  
>    thinkpad-scripts = python3.pkgs.callPackage ../tools/misc/thinkpad-scripts { };
>  
> +  thorium-browser = callPackage ../by-name/th/thorium-browser/package.nix { };

this can be removed, as you're using regular callPackage with no args, and by-name
