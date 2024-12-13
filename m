From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zeno-backends-*/plugins-*: init at 1.1.0
Date: Fri, 13 Dec 2024 10:57:37 +0000
Message-ID: <364855.rc1883754663@nixpkgs.nixlore.dev>
In-Reply-To: <364855.patch.b21706aeb4c0@nixpkgs.nixlore.dev>
References: <364855@nixpkgs.nixlore.dev> <364855.patch.b21706aeb4c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364855#discussion_r1883754663
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zenoh-plugin-mqtt/package.nix b/pkgs/by-name/ze/zenoh-plugin-mqtt/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    hash = "sha256-GsYT46mBsvvSW3BG2stVpERvelbRIiUaWTco39IY6/A=";
> +  };
> +
> +  cargoHash = "sha256-8q8pMUMciB8cPSpkeu9sjGJm6DxXicd0k/NJ+1uz4VU=";
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];

```suggestion
```
