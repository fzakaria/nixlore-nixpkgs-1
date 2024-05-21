From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_26: 26.0.0 -> 26.1.3
Date: Tue, 21 May 2024 15:13:35 +0000
Message-ID: <311475.rc1608509113@nixpkgs.nixlore.dev>
In-Reply-To: <311475.rc1606824760@nixpkgs.nixlore.dev>
References: <311475@nixpkgs.nixlore.dev> <311475.rc1606824760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311475#discussion_r1608509113
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -308,15 +308,15 @@ rec {
>    };
>  
>    docker_26 = callPackage dockerGen rec {
> -    version = "26.0.0";
> +    version = "26.1.2";

Done in https://github.com/NixOS/nixpkgs/commit/0234bac73cf53bee97ccdddef71748be10a88479
