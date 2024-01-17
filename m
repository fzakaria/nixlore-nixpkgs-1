From: "xbz-24" <xbz-24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dpp: init at 10.0.29
Date: Wed, 17 Jan 2024 03:18:56 +0000
Message-ID: <281320.rc1454464528@nixpkgs.nixlore.dev>
In-Reply-To: <281320.rc1453679940@nixpkgs.nixlore.dev>
References: <281320@nixpkgs.nixlore.dev> <281320.rc1453679940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281320#discussion_r1454464528
X-GitHub-Login: xbz-24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -624,6 +624,8 @@ with pkgs;
>  
>    domine = callPackage ../tools/misc/domine { };
>  
> +  dpp = callPackage ../development/libraries/dpp { };

    I tried doing this while following the structure from the readme
    dpp = callPackage ../by-name/dp/dpp/package.nix { };
  
  
    "pkgs/by-name/dp/dpp/package.nix" being the path where the modified derivation is
  
   but I did something wrong, can you help me identify my error?
