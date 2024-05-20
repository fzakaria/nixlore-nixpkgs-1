From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker_26: 26.0.0 -> 26.1.3
Date: Mon, 20 May 2024 14:02:54 +0000
Message-ID: <311475.rc1606824760@nixpkgs.nixlore.dev>
In-Reply-To: <311475.patch.0234bac73cf5@nixpkgs.nixlore.dev>
References: <311475@nixpkgs.nixlore.dev> <311475.patch.0234bac73cf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311475#discussion_r1606824760
X-GitHub-Login: wegank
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

Looks like 26.1.3 is out? https://docs.docker.com/engine/release-notes/26.1/
