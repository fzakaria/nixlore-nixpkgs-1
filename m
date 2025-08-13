From: "Yethal" <Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: Correct podman systemd service name
Date: Wed, 13 Aug 2025 19:56:02 +0000
Message-ID: <425170.rc2274491088@nixpkgs.nixlore.dev>
In-Reply-To: <425170.rc2274467056@nixpkgs.nixlore.dev>
References: <425170@nixpkgs.nixlore.dev> <425170.rc2274467056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425170#discussion_r2274491088
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -185,11 +185,9 @@ let
> [...]
> -            [
> -              "127.0.0.1:8080:9000"
> -            ]
> -          '';
> +          example = [
> +            "127.0.0.1:8080:9000"
> +          ];
>          };

This was a drive-by fix to https://github.com/NixOS/nixpkgs/pull/430058
