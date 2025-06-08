From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] packet: init at 0.3.4
Date: Sun, 08 Jun 2025 11:07:12 +0000
Message-ID: <413357.rc2134629562@nixpkgs.nixlore.dev>
In-Reply-To: <413357.rc2131651329@nixpkgs.nixlore.dev>
References: <413357@nixpkgs.nixlore.dev> <413357.rc2131651329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413357#discussion_r2134629562
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/packet/package.nix b/pkgs/by-name/pa/packet/package.nix
> @@ -0,0 +1,73 @@
> [...]
> +    owner = "nozwock";
> +    repo = "packet";
> +    tag = finalAttrs.version;
> +    hash = "sha256-s3R/RDfQAQR6Jdehco5TD+2GpG4y9sEl0moWMxv3PZE=";
> +  };
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {
> +    inherit (finalAttrs) src;

@make-42  You haven't made these changes yet. Any objections on this?
