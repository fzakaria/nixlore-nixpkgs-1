From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpv-handler: init at 0.3.16
Date: Thu, 12 Jun 2025 06:01:22 +0000
Message-ID: <414920.rc2141781502@nixpkgs.nixlore.dev>
In-Reply-To: <414920.patch.80f7a889ec92@nixpkgs.nixlore.dev>
References: <414920@nixpkgs.nixlore.dev> <414920.patch.80f7a889ec92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414920#discussion_r2141781502
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpv-handler/package.nix b/pkgs/by-name/mp/mpv-handler/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-RpfHUVZmhtneeu8PIfxinYG3/groJPA9QveDSvzU6Zo=";
> +  };
> +
> +  cargoHash = "sha256-FrE1PSRc7GTNUum05jNgKnzpDUc3FiS5CEM18It0lYY=";
> +  useFetchCargoVendor = true;
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +

```suggestion

passthru.updateScript = nix-update-script { };

```
