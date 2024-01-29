From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 12:58:41 +0000
Message-ID: <283768.rc1469557833@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.ad828be1ca61@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.ad828be1ca61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469557833
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netclient/package.nix b/pkgs/by-name/ne/netclient/package.nix
> @@ -1,34 +1,69 @@
> [...]
> +    owner = "nazarewk";
>      repo = "netclient";
> -    rev = "v${version}";
> -    hash = "sha256-7raWk4Y/ZrSaGKPLrrnD49aDALkZ+Nxycd+px8Eks10=";
> +    rev = "7262296d65f1e129f1475782c453bcf10f5f60d7";
> +    hash = "sha256-veh+k2WxfOqVFrUgyDOTuxI7Q87m8EH6LhrF0ZQr/tA=";
>    };
> +  vendorHash = "sha256-w7D79uUnfKg3rK9s9XSHWCtA/RbN9X9jc1eaOzCvVJk=";

```suggestion

  vendorHash = "sha256-w7D79uUnfKg3rK9s9XSHWCtA/RbN9X9jc1eaOzCvVJk=";
```
the formatting was already the standard we are using. We should keep it.
