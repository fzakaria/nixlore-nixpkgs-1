From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texpresso: init at 0-unstable-2024-03-24
Date: Tue, 26 Mar 2024 12:25:23 +0000
Message-ID: <299168.rc1539127571@nixpkgs.nixlore.dev>
In-Reply-To: <299168.rc1539111582@nixpkgs.nixlore.dev>
References: <299168@nixpkgs.nixlore.dev> <299168.rc1539111582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299168#discussion_r1539127571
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

I know, I'm just not sure if that's a good idea, as it represents something different
