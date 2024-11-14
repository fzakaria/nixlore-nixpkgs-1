From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chirpstack-mqtt-forwarder: init at 4.3.1
Date: Thu, 14 Nov 2024 02:51:50 +0000
Message-ID: <353917.rc1841491867@nixpkgs.nixlore.dev>
In-Reply-To: <353917.patch.0e70d9b61b70@nixpkgs.nixlore.dev>
References: <353917@nixpkgs.nixlore.dev> <353917.patch.0e70d9b61b70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353917#discussion_r1841491867
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix b/pkgs/by-name/ch/chirpstack-mqtt-forwarder/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  cargoHash = "sha256-1tAZjsjoVKUkrF0WAqxs9d+1w8/AqFGDfpFGAHvf+D0=";
> +
> +  nativeBuildInputs = [ protobuf ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.CoreFoundation
> +    darwin.apple_sdk.frameworks.Security
> +  ];

```suggestion
```
