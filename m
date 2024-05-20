From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_26: 26.0.0 -> 26.1.3
Date: Mon, 20 May 2024 16:23:41 +0000
Message-ID: <311475.rc1606989683@nixpkgs.nixlore.dev>
In-Reply-To: <311475.rc1606824760@nixpkgs.nixlore.dev>
References: <311475@nixpkgs.nixlore.dev> <311475.rc1606824760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311475#discussion_r1606989683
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

I can add that tomorrow.
