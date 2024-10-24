From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Package openfoam-org and add openfoam NixOS module
Date: Thu, 24 Oct 2024 15:55:32 +0000
Message-ID: <329527.rc1815290487@nixpkgs.nixlore.dev>
In-Reply-To: <329527.patch.4a345ab9447f@nixpkgs.nixlore.dev>
References: <329527@nixpkgs.nixlore.dev> <329527.patch.4a345ab9447f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329527#discussion_r1815290487
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openfoam-org/package.nix b/pkgs/by-name/op/openfoam-org/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +    bash
> +    m4
> +    flex
> +    bison
> +  ];
> +  buildInputs = [
> +    fftw
> +    mpi

```suggestion
```
Builds without. I think this is covered by `mpi.dev` below, no?
