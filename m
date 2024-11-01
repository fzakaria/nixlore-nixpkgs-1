From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitbox: init at 4.46.3
Date: Fri, 01 Nov 2024 15:10:16 +0000
Message-ID: <267064.rc1825934987@nixpkgs.nixlore.dev>
In-Reply-To: <267064.r2410260794@nixpkgs.nixlore.dev>
References: <267064@nixpkgs.nixlore.dev> <267064.r2410260794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267064#discussion_r1825934987
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -35822,6 +35822,8 @@ with pkgs;
>  
>    balanceofsatoshis = callPackage ../tools/misc/balanceofsatoshis { };
>  
> +  bitbox = libsForQt5.callPackage ../applications/blockchains/bitbox {};
> +

```suggestion
```
Not needed with pkgs/by-name
