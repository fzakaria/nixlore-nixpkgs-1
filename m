From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rename virtualglLib to virtualgl
Date: Tue, 04 Mar 2025 21:40:52 +0000
Message-ID: <387038.rc1980275410@nixpkgs.nixlore.dev>
In-Reply-To: <387038.rc1979927157@nixpkgs.nixlore.dev>
References: <387038@nixpkgs.nixlore.dev> <387038.rc1979927157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387038#discussion_r1980275410
X-GitHub-Login: corbinwunderlich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15455,16 +15455,10 @@ with pkgs;
>      extensionPack = virtualboxExtpack;
>    });
>  
> -  virtualglLib = callPackage ../tools/X11/virtualgl/lib.nix {
> +  virtualgl = callPackage ../tools/X11/virtualgl/default.nix {

Seems reasonable, I'll do that
