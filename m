From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pystac-client: init at 0.8.3
Date: Mon, 26 Aug 2024 14:46:27 +0000
Message-ID: <337434.rc1731362399@nixpkgs.nixlore.dev>
In-Reply-To: <337434.rc1731126888@nixpkgs.nixlore.dev>
References: <337434@nixpkgs.nixlore.dev> <337434.rc1731126888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337434#discussion_r1731362399
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -10501,6 +10501,8 @@ self: super: with self; {
>  
>    pystac = callPackage ../development/python-modules/pystac { };
>  
> +  pystac-client = callPackage ../development/python-modules/pystac-client { };

The python package must be added to python-packages.nix to be called correctly.
