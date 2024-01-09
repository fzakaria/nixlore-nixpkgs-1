From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_25: init at 25.0.3
Date: Tue, 09 Jan 2024 21:42:25 +0000
Message-ID: <278607.rc1446645990@nixpkgs.nixlore.dev>
In-Reply-To: <278607.patch.f633463751ac@nixpkgs.nixlore.dev>
References: <278607@nixpkgs.nixlore.dev> <278607.patch.f633463751ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278607#discussion_r1446645990
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -31125,7 +31125,7 @@ with pkgs;
>    dnglab = callPackage ../tools/graphics/dnglab { };
>  
>    inherit (callPackage ../applications/virtualization/docker {})
> -    docker_20_10 docker_24;
> +    docker_20_10 docker_24 docker_25_rc1;

Just use the major version, as this updates, it will be the stable version. The default should only be changed when it hits a stable release.
```suggestion
    docker_20_10 docker_24 docker_25;
```
