From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiper: init at 0.2.1
Date: Sun, 26 May 2024 14:54:57 +0000
Message-ID: <312615.rc1615219236@nixpkgs.nixlore.dev>
In-Reply-To: <312615.rc1615212716@nixpkgs.nixlore.dev>
References: <312615@nixpkgs.nixlore.dev> <312615.rc1615212716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312615#discussion_r1615219236
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wiper/package.nix b/pkgs/by-name/wi/wiper/package.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-gYWTv0AXOmpx9Nc8akBMVWkESI0AtnGgvfH9hQZ0peo=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk.frameworks.Foundation ];
> +
> +  meta = {
> +    description = "A tui disk cleanup tool";

Oh they have change it since last time I looked.
