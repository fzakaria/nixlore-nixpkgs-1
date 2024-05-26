From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wiper: init at 0.2.1
Date: Sun, 26 May 2024 14:17:57 +0000
Message-ID: <312615.rc1615212716@nixpkgs.nixlore.dev>
In-Reply-To: <312615.patch.c78228cc020b@nixpkgs.nixlore.dev>
References: <312615@nixpkgs.nixlore.dev> <312615.patch.c78228cc020b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312615#discussion_r1615212716
X-GitHub-Login: uncenter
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

```suggestion
    description = "Disk analyser and cleanup tool";
```
From the GitHub repository's description.
