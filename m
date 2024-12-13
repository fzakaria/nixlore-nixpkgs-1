From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeno-backends-*/plugins-*: init at 1.1.0
Date: Fri, 13 Dec 2024 10:58:06 +0000
Message-ID: <364855.rc1883755355@nixpkgs.nixlore.dev>
In-Reply-To: <364855.patch.6624a1922462@nixpkgs.nixlore.dev>
References: <364855@nixpkgs.nixlore.dev> <364855.patch.6624a1922462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364855#discussion_r1883755355
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenoh-plugin-webserver/package.nix b/pkgs/by-name/ze/zenoh-plugin-webserver/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +    hash = "sha256-fdnag/IcGMZUti62y3rLMZ3lt42cd3SSa8kZFXVn6BQ=";
> +  };
> +
> +  cargoHash = "sha256-YckyHArQG/mYmDdA2qt4Wmw7Agx/CItjIgajJD0O5WA=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];

```suggestion
```
