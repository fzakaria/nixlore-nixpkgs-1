From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sat, 21 Sep 2024 04:46:43 +0000
Message-ID: <343376.rc1769472296@nixpkgs.nixlore.dev>
In-Reply-To: <343376.rc1769461953@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev> <343376.rc1769461953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#discussion_r1769472296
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

So I guess this boils down to whether there's use cases for nbqa as a library. @Pandapip1, do you have a need for this? Or do you know of any other Python packages which use nbqa as a library?
