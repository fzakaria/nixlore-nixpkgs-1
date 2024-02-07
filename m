From: "fsnkty" <fsnkty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sysbox: init at 0.6.2
Date: Wed, 07 Feb 2024 07:55:05 +0000
Message-ID: <273241.rc1481026377@nixpkgs.nixlore.dev>
In-Reply-To: <273241.patch.633a0e50ba36@nixpkgs.nixlore.dev>
References: <273241@nixpkgs.nixlore.dev> <273241.patch.633a0e50ba36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273241#discussion_r1481026377
X-GitHub-Login: fsnkty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -908,6 +908,8 @@ with pkgs;
>  
>    docker-slim = callPackage ../applications/virtualization/docker-slim { };
>  
> +  sysbox = callPackage ../applications/virtualization/sysbox { };

is this needed? `pkgs/by-name` should likely be used instead.
