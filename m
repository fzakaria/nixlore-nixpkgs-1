From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-judge: init at 1.8.0
Date: Fri, 10 Nov 2023 18:19:12 +0000
Message-ID: <266576.rc1389731351@nixpkgs.nixlore.dev>
In-Reply-To: <266576.r1725320178@nixpkgs.nixlore.dev>
References: <266576@nixpkgs.nixlore.dev> <266576.r1725320178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266576#discussion_r1389731351
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26404,6 +26404,8 @@ with pkgs;
>  
>    go-cqhttp = callPackage ../servers/go-cqhttp { };
>  
> +  go-judge = callPackage ../servers/go-judge { };
> +

New packages are recommended to be placed in `pkgs/by-name` https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
```suggestion
```
