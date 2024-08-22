From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boundary: 0.15.4 -> 0.17.1
Date: Thu, 22 Aug 2024 12:02:06 +0000
Message-ID: <331913.rc1726924526@nixpkgs.nixlore.dev>
In-Reply-To: <331913.patch.f131e4ffd10a@nixpkgs.nixlore.dev>
References: <331913@nixpkgs.nixlore.dev> <331913.patch.f131e4ffd10a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331913#discussion_r1726924526
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/boundary/package.nix b/pkgs/by-name/bo/boundary/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +        stripRoot = false;
> +      };
> +      "x86_64-linux" = fetchzip {
> +        url = url' version "linux_amd64";
> +        hash = "sha256-1yDIyAaYbWrtgHvuta8KrYam/Q/rfNYNqgl7EXfQ+5E=";
> +        stripRoot = false;
> +      };
> +    };

sources do not belong into passthru. Please move them out and up.
