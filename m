From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Thu, 20 Feb 2025 16:20:26 +0000
Message-ID: <329213.rc1963921762@nixpkgs.nixlore.dev>
In-Reply-To: <329213.patch.e1cdf0d0c54b@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev> <329213.patch.e1cdf0d0c54b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#discussion_r1963921762
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/packages/openfoam-com.section.md b/doc/packages/openfoam-com.section.md
> @@ -0,0 +1,26 @@
> +# OpenFOAM (com) {#sec-openfoam-com}
> +
> +Unfortunately, OpenFOAM binaries assume you execute them via `bash`, after sourcing `$OPENFOAM_DIR/etc/bashrc`.
> +To avoid this, binaries from the derivation are wrapped so that they are executed with these requirements.
> +
> +Additionally, most of its binaries are also able to run in parallel via `mpi`.
> +To make invocations easier, each binary is also wrapped to run via `mpi`, such as `simpleFoam-mpi`.

```suggestion
Most OpenFOAM binaries are also able to run in parallel via `mpi`.
To make invocations easier, each binary has an additional wrapper, such as `simpleFoam-mpi`.
```
