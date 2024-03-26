From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texpresso: init at 0-unstable-2024-03-24
Date: Tue, 26 Mar 2024 12:16:50 +0000
Message-ID: <299168.rc1539111582@nixpkgs.nixlore.dev>
In-Reply-To: <299168.patch.111f39d7f231@nixpkgs.nixlore.dev>
References: <299168@nixpkgs.nixlore.dev> <299168.patch.111f39d7f231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299168#discussion_r1539111582
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24870,6 +24870,10 @@ with pkgs;
>  
>    tet = callPackage ../development/tools/misc/tet { };
>  
> +  texpresso = callPackage ../tools/typesetting/tex/texpresso {
> +    tectonic-unwrapped = callPackage ../tools/typesetting/tex/texpresso/tectonic.nix { };

Is there a reason to call this tectonic-unwrapped, when it seems to be a forked version of tectonic?
