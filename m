From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aeron-cpp: init at 1.42.1
Date: Mon, 20 Nov 2023 13:09:35 +0000
Message-ID: <268707.rc1399184813@nixpkgs.nixlore.dev>
In-Reply-To: <268707.r1739789374@nixpkgs.nixlore.dev>
References: <268707@nixpkgs.nixlore.dev> <268707.r1739789374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268707#discussion_r1399184813
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18262,6 +18262,8 @@ with pkgs;
>  
>    aeron = callPackage ../servers/aeron { };
>  
> +  aeron-cpp = callPackage ../servers/aeron-cpp { };
> +

New top-level packages should go to `pkgs/by-name` https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
```suggestion
```
