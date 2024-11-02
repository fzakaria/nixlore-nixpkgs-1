From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] liboprf: init at 0.2.0
Date: Sat, 02 Nov 2024 14:02:53 +0000
Message-ID: <291370.rc1826574583@nixpkgs.nixlore.dev>
In-Reply-To: <291370.patch.208e04d23969@nixpkgs.nixlore.dev>
References: <291370@nixpkgs.nixlore.dev> <291370.patch.208e04d23969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291370#discussion_r1826574583
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21168,6 +21168,8 @@ with pkgs;
>  
>    libnats-c = callPackage ../development/libraries/libnats-c { };
>  
> +  # liboprf = callPackage ../development/libraries/liboprf { };
> +

```suggestion
```
