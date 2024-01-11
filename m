From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_25: init at 25.0.3
Date: Thu, 11 Jan 2024 04:32:52 +0000
Message-ID: <278607.rc1448280765@nixpkgs.nixlore.dev>
In-Reply-To: <278607.rc1446645990@nixpkgs.nixlore.dev>
References: <278607@nixpkgs.nixlore.dev> <278607.rc1446645990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278607#discussion_r1448280765
X-GitHub-Login: jmbaur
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

makes sense! Thanks :)
