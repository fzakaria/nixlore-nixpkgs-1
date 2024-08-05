From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefly-iii-data-importer: init at 1.5.4
Date: Mon, 05 Aug 2024 16:46:16 +0000
Message-ID: <331823.rc1704390290@nixpkgs.nixlore.dev>
In-Reply-To: <331823.patch.06e2f97745d6@nixpkgs.nixlore.dev>
References: <331823@nixpkgs.nixlore.dev> <331823.patch.06e2f97745d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331823#discussion_r1704390290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefly-iii-data-importer/package.nix b/pkgs/by-name/fi/firefly-iii-data-importer/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  strictDeps = true;
> +
> +  vendorHash = "sha256-uClTcT6qZSN2UNop4+T0c3GNozASCUk6enMfYPmzsz8=";
> +
> +  npmDeps = fetchNpmDeps {
> +    inherit src;
> +    name = "${pname}-npm-deps";
> +    hash = npmDepsHash;

```suggestion
    hash = "sha256-AdSPHK9Ws/VMqzuvfbShdAl1va65G1K0N379JS4Az5E=";
```
