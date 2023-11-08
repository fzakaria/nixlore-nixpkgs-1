From: "proglottis" <proglottis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par2cmdline-turbo: init at 1.1.1
Date: Wed, 08 Nov 2023 00:03:09 +0000
Message-ID: <264706.rc1385776930@nixpkgs.nixlore.dev>
In-Reply-To: <264706.rc1385747443@nixpkgs.nixlore.dev>
References: <264706@nixpkgs.nixlore.dev> <264706.rc1385747443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264706#discussion_r1385776930
X-GitHub-Login: proglottis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11861,6 +11861,8 @@ with pkgs;
>  
>    par2cmdline = callPackage ../tools/networking/par2cmdline { };
>  
> +  par2cmdline-turbo = callPackage ../by-name/pa/par2cmdline-turbo/package.nix { };
> +

:heavy_check_mark: thanks
