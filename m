From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jellyfin, jellyfin-web: 10.9.1 -> 10.9.3, 10.9.2 -> 10.9.3
Date: Mon, 27 May 2024 07:40:02 +0000
Message-ID: <314775.rc1615610261@nixpkgs.nixlore.dev>
In-Reply-To: <314775.rc1615515042@nixpkgs.nixlore.dev>
References: <314775@nixpkgs.nixlore.dev> <314775.rc1615515042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314775#discussion_r1615610261
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/jellyfin/web.nix b/pkgs/servers/jellyfin/web.nix
> @@ -1,41 +1,44 @@
> [...]
> -        darwinMinVersion = "10.15";
> -        darwinSdkVersion = "11.0";
> -      }
> +      overrideSDK stdenv
> +        {
> +          darwinMinVersion = "10.15";
> +          darwinSdkVersion = "11.0";
> +        }

Fixed with `nixfmt-rfc-style`.
