From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepcool-digital-linux: init package and module
Date: Mon, 23 Jun 2025 19:10:51 +0000
Message-ID: <418236.rc2162361107@nixpkgs.nixlore.dev>
In-Reply-To: <418236.patch.9f9d9144e01d@nixpkgs.nixlore.dev>
References: <418236@nixpkgs.nixlore.dev> <418236.patch.9f9d9144e01d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418236#discussion_r2162361107
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deepcool-digital-linux/package.nix b/pkgs/by-name/de/deepcool-digital-linux/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cargoHash = "sha256-K1pEbUyENPUS4QK0lztWmw8ov1fGrx8KHdODmSByfek=";
> +
> +  buildInputs = [ libudev-zero ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +  ];
> +

can be tested with `nix run nixpkgs#nix-update -- deepcool-digital-linux`
```suggestion

  passthru.updateScript = nix-update-script { };

```
