From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 10 Jun 2025 21:14:18 +0000
Message-ID: <406740.rc2138778792@nixpkgs.nixlore.dev>
In-Reply-To: <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.patch.2a2c3d2a9752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2138778792
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix b/pkgs/development/cuda-modules/_cuda/db/ingest_releases_file.nix
> @@ -0,0 +1,90 @@
> +# NOTE: belongs in cudaLib
> +# NOTE: cf. tensorrt/releases.nix for a sample input
> +# NOTE: included in db/default.nix
> +let
> +  inherit (import ./nixpkgs_paths.nix) libPath;
> +  inherit (import ./columnar.nix)
> +    unit
> +    ;

```suggestion
  inherit (import ./columnar.nix) unit;
```
