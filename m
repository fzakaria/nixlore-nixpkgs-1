From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init MultiQC at 1.23
Date: Tue, 07 May 2024 17:03:31 +0000
Message-ID: <284361.rc1592811238@nixpkgs.nixlore.dev>
In-Reply-To: <284361.patch.b07ec5941f3d@nixpkgs.nixlore.dev>
References: <284361@nixpkgs.nixlore.dev> <284361.patch.b07ec5941f3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284361#discussion_r1592811238
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -42054,4 +42054,6 @@ with pkgs;
>    insulator2 = callPackage ../applications/misc/insulator2 {};
>  
>    animdl = python3Packages.callPackage ../applications/video/animdl { };
> +
> +  multiqc = callPackage ../applications/science/biology/multiqc { };

I'd use `pkgs/by-name` and avoid editing the way too large `all-packages.nix`.
