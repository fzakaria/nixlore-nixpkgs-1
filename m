From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sirius: 7.4.3 -> 7.5.2
Date: Tue, 30 Jan 2024 10:41:26 +0000
Message-ID: <284975.rc1470988094@nixpkgs.nixlore.dev>
In-Reply-To: <284975.patch.297b4fcc5dab@nixpkgs.nixlore.dev>
References: <284975@nixpkgs.nixlore.dev> <284975.patch.297b4fcc5dab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284975#discussion_r1470988094
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sirius/package.nix b/pkgs/by-name/si/sirius/package.nix
> @@ -37,20 +38,15 @@ assert builtins.elem gpuBackend [ "none" "cuda" "rocm" ];
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    hash = "sha256-s4rO+dePvtvn41wxCvbqgQGrEckWmfng7sPX2M8OPB0=";
> +    hash = "sha256-DYie6ufgZNqg7ohlIed3Bo+sqLKHOxWXTwAkea2guLk=";
>    };
>  
> -  postPatch = ''
> -    substituteInPlace src/gpu/acc_blas_api.hpp \

The convention here would be to put this change in a patch file, since the is no dynamic/output related content.
