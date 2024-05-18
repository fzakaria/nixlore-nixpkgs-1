From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubefetch: init at 0.7.2
Date: Sat, 18 May 2024 21:24:50 +0000
Message-ID: <312735.rc1605899025@nixpkgs.nixlore.dev>
In-Reply-To: <312735.r2064951525@nixpkgs.nixlore.dev>
References: <312735@nixpkgs.nixlore.dev> <312735.r2064951525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312735#discussion_r1605899025
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1905,6 +1905,8 @@ with pkgs;
>  
>    kstart = callPackage ../tools/security/kstart { };
>  
> +  kubefetch = callPackage ../tools/misc/kubefetch { };
> +

```suggestion
```
