From: "MakiseKurisu" <MakiseKurisu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fastapi-dls: init
Date: Tue, 25 Feb 2025 15:01:43 +0000
Message-ID: <358647.rc1969963640@nixpkgs.nixlore.dev>
In-Reply-To: <358647.rc1880043944@nixpkgs.nixlore.dev>
References: <358647@nixpkgs.nixlore.dev> <358647.rc1880043944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358647#discussion_r1969963640
X-GitHub-Login: MakiseKurisu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/fastapi-dls.nix b/nixos/modules/services/misc/fastapi-dls.nix
> @@ -0,0 +1,133 @@
> [...]
> +        type = lib.types.str;
> +        default = "127.0.0.1";
> +        description = "The IP address on which `fastapi-dls` listens.";
> +      };
> +
> +      listenPort = lib.mkOption {
> +        type = lib.types.port;
> +        default = 443;

Default port updated to 8081 which is a deprecated port for DLS.
