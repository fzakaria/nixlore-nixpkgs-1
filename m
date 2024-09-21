From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sat, 21 Sep 2024 03:34:34 +0000
Message-ID: <343376.rc1769463437@nixpkgs.nixlore.dev>
In-Reply-To: <343376.rc1769461953@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev> <343376.rc1769461953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#discussion_r1769463437
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1054,6 +1054,7 @@ mapAliases ({
>  
>    ### N ###
>  
> +  nbqa = lib.warn "nbqa has been moved to python3Packages.nbqa" python3Packages.nbqa; # Added 2024-09-20

Having it available both as `pkgs.nbqa` and `pkgs.python3Packages.nbqa` has value - some users just want to use the CLI, and others actually want to interact with it via Python.
