From: "x123" <x123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crusader: init at 0.3.2
Date: Sun, 19 Jan 2025 18:17:19 +0000
Message-ID: <374879.rc1921606619@nixpkgs.nixlore.dev>
In-Reply-To: <374879.rc1921547110@nixpkgs.nixlore.dev>
References: <374879@nixpkgs.nixlore.dev> <374879.rc1921547110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374879#discussion_r1921606619
X-GitHub-Login: x123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crusader/package.nix b/pkgs/by-name/cr/crusader/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    repo = "crusader";
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-M5zMOOYDS91p0EuDSlQ3K6eiVQpbX6953q+cXBMix2s=";
> +  };
> +
> +  sourceRoot = "${src.name}/src";
> +
> +  cargoDeps = rustPlatform.fetchCargoVendor {

Nevermind, I changed it to the same style I see almost everywhere else:

```
  useFetchCargoVendor = true;
  cargoHash = "sha256-f0TWiRX203/gNsa9UEr/1Bv+kUxLAK/Zlw+S693xZlE=";
```
