From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httpy-cli: init at 1.1.0
Date: Sun, 25 Feb 2024 21:20:32 +0000
Message-ID: <291422.rc1501899812@nixpkgs.nixlore.dev>
In-Reply-To: <291422.r1899752432@nixpkgs.nixlore.dev>
References: <291422@nixpkgs.nixlore.dev> <291422.r1899752432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291422#discussion_r1501899812
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -32172,6 +32172,8 @@ with pkgs;
>  
>    hpmyroom = libsForQt5.callPackage ../applications/networking/hpmyroom { };
>  
> +  httpy-cli = callPackage ../applications/networking/httpy-cli { };
> +

```suggestion
```
