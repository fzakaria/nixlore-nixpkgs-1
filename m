From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirpstack-udp-forwarder: init at 4.1.8
Date: Thu, 14 Nov 2024 02:45:23 +0000
Message-ID: <353918.rc1841487976@nixpkgs.nixlore.dev>
In-Reply-To: <353918.patch.1c6e710aa32a@nixpkgs.nixlore.dev>
References: <353918@nixpkgs.nixlore.dev> <353918.patch.1c6e710aa32a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353918#discussion_r1841487976
X-GitHub-Login: Aleksanaa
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

```suggestion
```
