From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par2cmdline-turbo: init at 1.1.1
Date: Tue, 07 Nov 2023 12:01:49 +0000
Message-ID: <264706.rc1384809368@nixpkgs.nixlore.dev>
In-Reply-To: <264706.r1717517484@nixpkgs.nixlore.dev>
References: <264706@nixpkgs.nixlore.dev> <264706.r1717517484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264706#discussion_r1384809368
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11859,6 +11859,8 @@ with pkgs;
>  
>    par2cmdline = callPackage ../tools/networking/par2cmdline { };
>  
> +  par2cmdline-turbo = callPackage ../tools/networking/par2cmdline-turbo { };
> +

New packages are recommended to go to `pkgs/by-name` https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
