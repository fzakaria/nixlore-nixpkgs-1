From: "confusedalex" <confusedalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] talecast: init at 0.1.39
Date: Tue, 02 Jul 2024 17:46:34 +0000
Message-ID: <321113.rc1662935980@nixpkgs.nixlore.dev>
In-Reply-To: <321113.rc1662735452@nixpkgs.nixlore.dev>
References: <321113@nixpkgs.nixlore.dev> <321113.rc1662735452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321113#discussion_r1662935980
X-GitHub-Login: confusedalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/talecast/package.nix b/pkgs/by-name/ta/talecast/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  rustPlatform,
> +  pkg-config,
> +  openssl,
> +}:
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "talecast";
> +  version = "0.1.39";

I'm really glad for your suggestions and the warm welcoming :) The latest tag is 1.20, but the cargo package versions says 1.39. Which versions should be used?

@getchoo
