From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] xppen: init package with nixos module
Date: Fri, 02 Feb 2024 00:32:09 +0000
Message-ID: <285660.rc1475369022@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660#discussion_r1475369022
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14780,6 +14780,8 @@ with pkgs;
>  
>    xfstests = callPackage ../tools/misc/xfstests { };
>  
> +  xppen = callPackage ../tools/misc/xppen { };

This package might need to be moved to [`pkgs/by-name`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md)
