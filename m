From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ersatztv: init at 25.8.0; nixos/ersatztv init module
Date: Mon, 01 Sep 2025 14:51:35 +0000
Message-ID: <348655.rc2314163218@nixpkgs.nixlore.dev>
In-Reply-To: <348655.rc2314090159@nixpkgs.nixlore.dev>
References: <348655@nixpkgs.nixlore.dev> <348655.rc2314090159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348655#discussion_r2314163218
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/ersatztv.nix b/nixos/modules/services/misc/ersatztv.nix
> @@ -0,0 +1,126 @@
> [...]
> +
> +      configDir = mkOption {
> +        type = path;
> +        default = "/var/lib/ersatztv";
> +        description = ''
> +          Directory containing the server configuration files and SQLite Database file
> +        '';
> +      };

I asked in contributors, and it seems like what @ambroisie is saying would be pretty much the way to go.

Context: https://matrix.to/#/!CTCrFzsBPYmDLmrja4:0upti.me/$nx1t-17R30Fs2nDCTJeZ0SN2o273qlj5He_oXx5DAbQ?via=nixos.org&via=matrix.org&via=tchncs.de
