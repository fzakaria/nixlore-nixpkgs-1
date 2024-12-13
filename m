From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeno-backends-*/plugins-*: init at 1.1.0
Date: Fri, 13 Dec 2024 10:56:49 +0000
Message-ID: <364855.rc1883753605@nixpkgs.nixlore.dev>
In-Reply-To: <364855.patch.6ed895d5553e@nixpkgs.nixlore.dev>
References: <364855@nixpkgs.nixlore.dev> <364855.patch.6ed895d5553e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364855#discussion_r1883753605
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenoh-backend-influxdb/package.nix b/pkgs/by-name/ze/zenoh-backend-influxdb/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-kaaOcRDqqZvVNfCuIKYJAPK+KLUE41/1R/Cih4cpVjw=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +    darwin.apple_sdk.frameworks.SystemConfiguration
> +  ];

```suggestion
```
