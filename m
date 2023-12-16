From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: add segrevert patch for wine 9.0-rc1-staging
Date: Sat, 16 Dec 2023 04:12:03 +0000
Message-ID: <274542.rc1428680166@nixpkgs.nixlore.dev>
In-Reply-To: <274542.patch.983f9e0b4bff@nixpkgs.nixlore.dev>
References: <274542@nixpkgs.nixlore.dev> <274542.patch.983f9e0b4bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274542#discussion_r1428680166
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -1,54 +1,70 @@
> [...]
> +  makeBinaryWrapper,
> +  pkg-config,
> +  libGL,
> +  libxkbcommon,
> +  xorg,
> +  wineWowPackages,
> +  fetchpatch,
> +}: let

```suggestion
}: let
# wine-staging doesn't support overrideAttrs for now
```
