From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] litterbox: init at 1.9
Date: Fri, 10 Nov 2023 18:24:54 +0000
Message-ID: <266526.rc1389737314@nixpkgs.nixlore.dev>
In-Reply-To: <266526.r1725328821@nixpkgs.nixlore.dev>
References: <266526@nixpkgs.nixlore.dev> <266526.r1725328821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266526#discussion_r1389737314
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -33413,6 +33413,8 @@ with pkgs;
>  
>    linuxsampler = callPackage ../applications/audio/linuxsampler { };
>  
> +  litterbox = callPackage ../applications/networking/irc/litterbox { };
> +

New packages are recommended to go to `pkgs/by-name` https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md

```suggestion

```
