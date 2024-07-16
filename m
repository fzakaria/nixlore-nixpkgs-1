From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] goread: init at 1.6.5
Date: Tue, 16 Jul 2024 18:15:20 +0000
Message-ID: <327694.rc1679847393@nixpkgs.nixlore.dev>
In-Reply-To: <327694.r2180965576@nixpkgs.nixlore.dev>
References: <327694@nixpkgs.nixlore.dev> <327694.r2180965576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327694#discussion_r1679847393
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5364,6 +5364,8 @@ with pkgs;
>  
>    gohai = callPackage ../tools/system/gohai { };
>  
> +  goread = callPackage ../by-name/go/goread { };
> +

```suggestion
```
unneeded with by-name
