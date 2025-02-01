From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-slack: init at 0.1.4
Date: Sat, 01 Feb 2025 13:06:36 +0000
Message-ID: <358856.rc1938273223@nixpkgs.nixlore.dev>
In-Reply-To: <358856.patch.5837cd48c2d5@nixpkgs.nixlore.dev>
References: <358856@nixpkgs.nixlore.dev> <358856.patch.5837cd48c2d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358856#discussion_r1938273223
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-8U6ifMLRF7PJyG3hWKgBtj/noO/eCXXD60aeB4p2W54=";
> +
> +  buildInputs = lib.optional (!withGoolm) olm;
> +  tags = lib.optional withGoolm "goolm";
> +
> +  doCheck = false;

Please add a comment explaining why checks are disabled
