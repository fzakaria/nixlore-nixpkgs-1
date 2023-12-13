From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quinze: init at 2018-09-22
Date: Wed, 13 Dec 2023 08:06:26 +0000
Message-ID: <273789.rc1424982818@nixpkgs.nixlore.dev>
In-Reply-To: <273789.r1779049430@nixpkgs.nixlore.dev>
References: <273789@nixpkgs.nixlore.dev> <273789.r1779049430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273789#discussion_r1424982818
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -30026,6 +30026,8 @@ with pkgs;
>  
>    quattrocento-sans = callPackage ../data/fonts/quattrocento-sans { };
>  
> +  quinze = callPackage ../data/fonts/quinze { };
> +

```suggestion
```
New top-level packages should go to `pkgs/by-name` https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
