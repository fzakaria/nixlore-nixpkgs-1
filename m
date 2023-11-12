From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmodman: init at 0.2.3
Date: Sun, 12 Nov 2023 13:48:39 +0000
Message-ID: <266887.rc1390415077@nixpkgs.nixlore.dev>
In-Reply-To: <266887.r1726259164@nixpkgs.nixlore.dev>
References: <266887@nixpkgs.nixlore.dev> <266887.r1726259164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266887#discussion_r1390415077
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1532,6 +1532,8 @@ with pkgs;
>  
>    davinci-resolve = callPackage ../applications/video/davinci-resolve { };
>  
> +  dmodman = callPackage ../tools/games/dmodman { };
> +

```suggestion
```
New top-level packages should go to `pkgs/by-name` https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
