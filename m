From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxeddsa: init at 2.0.0, python312Packages.xeddsa: init at 1.1.0
Date: Wed, 30 Apr 2025 10:43:26 +0000
Message-ID: <402972.rc2068413929@nixpkgs.nixlore.dev>
In-Reply-To: <402972.patch.726d7ab9d134@nixpkgs.nixlore.dev>
References: <402972@nixpkgs.nixlore.dev> <402972.patch.726d7ab9d134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402972#discussion_r2068413929
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10284,6 +10284,10 @@ with pkgs;
>    };
>    libxcrypt-legacy = libxcrypt.override { enableHashes = "all"; };
>  
> +  libxeddsa = callPackage ../development/libraries/libxeddsa { };
> +
> +  xeddsa = python3Packages.xeddsa;
> +

We don't need to expose this here since it's not an application, but just a python library.

```suggestion
```
