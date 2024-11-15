From: "stv0g" <stv0g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirpstack-udp-forwarder: init at 4.1.8
Date: Fri, 15 Nov 2024 13:25:45 +0000
Message-ID: <353918.rc1843766790@nixpkgs.nixlore.dev>
In-Reply-To: <353918.rc1841487976@nixpkgs.nixlore.dev>
References: <353918@nixpkgs.nixlore.dev> <353918.rc1841487976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353918#discussion_r1843766790
X-GitHub-Login: stv0g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix b/pkgs/by-name/ch/chirpstack-udp-forwarder/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  cargoHash = "sha256-7ugrIVT4SYrqPqF0CrLU+/Ep/p9H7/on3hkZ5JzY9AE=";
> +
> +  nativeBuildInputs = [ protobuf ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.CoreFoundation
> +    darwin.apple_sdk.frameworks.Security
> +  ];

Fixed in 46d1979f0fa6
