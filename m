From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] par2cmdline-turbo: init at 1.1.1
Date: Tue, 07 Nov 2023 23:46:41 +0000
Message-ID: <264706.rc1385747443@nixpkgs.nixlore.dev>
In-Reply-To: <264706.r1719017702@nixpkgs.nixlore.dev>
References: <264706@nixpkgs.nixlore.dev> <264706.r1719017702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264706#discussion_r1385747443
X-GitHub-Login: Lurkki14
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

```suggestion
```
This isn't needed with the package being in `pkgs/by-name`
