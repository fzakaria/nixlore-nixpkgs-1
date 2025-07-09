From: "Bohreromir" <Bohreromir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Wed, 09 Jul 2025 19:09:54 +0000
Message-ID: <405028.rc2195790829@nixpkgs.nixlore.dev>
In-Reply-To: <405028.rc2097323472@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.rc2097323472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2195790829
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phidget22/default.nix b/pkgs/development/python-modules/phidget22/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  libphidget22,
> +  libphidget22extra,
> +}:
> +let
> +  pname = "phidget22";
> +  version = "1.22.20250422";
> +  format = "wheel";

they are now
