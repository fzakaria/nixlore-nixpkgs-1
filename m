From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Thu, 27 Mar 2025 13:17:48 +0000
Message-ID: <358647.rc2016563605@nixpkgs.nixlore.dev>
In-Reply-To: <358647.rc2015139263@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev> <358647.rc2015139263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#discussion_r2016563605
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fastapi-dls.nix b/nixos/modules/services/misc/fastapi-dls.nix
> @@ -0,0 +1,102 @@
> [...]
> +
> +      listenAddress = lib.mkOption {
> +        type = lib.types.str;
> +        default = "127.0.0.1";
> +        description = "The IP address on which `fastapi-dls` listens.";
> +      };
> +
> +      listenPort = lib.mkOption {

Fixed.
