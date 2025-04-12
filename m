From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flexbv-free: init at 5.0687
Date: Sat, 12 Apr 2025 17:06:54 +0000
Message-ID: <395609.rc2040699981@nixpkgs.nixlore.dev>
In-Reply-To: <395609.patch.45666a27c051@nixpkgs.nixlore.dev>
References: <395609@nixpkgs.nixlore.dev> <395609.patch.45666a27c051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395609#discussion_r2040699981
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flexbv-free/package.nix b/pkgs/by-name/fl/flexbv-free/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +          glib
> +        ]
> +      }
> +      )
> +  '';
> +
> +  meta = {
> +    description = "FlexBV FREE Edition - Modern Boardview software for Win, macOS and Linux";

https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
description should not start with the name of the package
