From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] halo: init at 2.15.1
Date: Wed, 08 May 2024 17:46:41 +0000
Message-ID: <310156.rc1594411922@nixpkgs.nixlore.dev>
In-Reply-To: <310156.r2046289014@nixpkgs.nixlore.dev>
References: <310156@nixpkgs.nixlore.dev> <310156.r2046289014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310156#discussion_r1594411922
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1876,6 +1876,8 @@ with pkgs;
>  
>    fwbuilder = libsForQt5.callPackage ../tools/security/fwbuilder { };
>  
> +  halo = callPackage ../servers/halo { };

```suggestion
```
