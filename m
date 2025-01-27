From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.nixpkgs-updaters-library: init at 1.0.2
Date: Mon, 27 Jan 2025 10:38:42 +0000
Message-ID: <376386.rc1930313478@nixpkgs.nixlore.dev>
In-Reply-To: <376386.rc1930292121@nixpkgs.nixlore.dev>
References: <376386@nixpkgs.nixlore.dev> <376386.rc1930292121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376386#discussion_r1930313478
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9454,6 +9456,8 @@ self: super: with self; {
>  
>    nunavut = callPackage ../development/python-modules/nunavut { };
>  
> +  nupd = callPackage ../development/python-modules/nupd { };

I would like to keep the name short of this package, I changed nbdb to nonbloat-db though
