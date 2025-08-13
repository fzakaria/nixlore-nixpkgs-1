From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix: Correct podman systemd service name
Date: Wed, 13 Aug 2025 19:46:58 +0000
Message-ID: <425170.rc2274467056@nixpkgs.nixlore.dev>
In-Reply-To: <425170.patch.68710f4064b6@nixpkgs.nixlore.dev>
References: <425170@nixpkgs.nixlore.dev> <425170.patch.68710f4064b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425170#discussion_r2274467056
X-GitHub-Login: wolfgangwalther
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

Not sure what this change is about - is this correct? From what I understand, it's not?
