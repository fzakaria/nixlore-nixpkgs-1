From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playit: init at 0.15.26
Date: Wed, 10 Apr 2024 16:13:20 +0000
Message-ID: <294103.rc1559737868@nixpkgs.nixlore.dev>
In-Reply-To: <294103.rc1559288878@nixpkgs.nixlore.dev>
References: <294103@nixpkgs.nixlore.dev> <294103.rc1559288878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294103#discussion_r1559737868
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/playit/package.nix b/pkgs/by-name/pl/playit/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  cargoHash = "sha256-PMaDU/6Y/t78uJ98qKGc+4WDX18SPN8PwLZqOqYW4yo=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +
> +  doCheck = false;

It worked, I do not have a darwin machine to test on.
