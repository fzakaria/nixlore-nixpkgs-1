From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] {_cuda.extensions,pkgsCuda,pkgsForCudaArch}: init
Date: Thu, 17 Jul 2025 04:30:08 +0000
Message-ID: <406568.rc2212227599@nixpkgs.nixlore.dev>
In-Reply-To: <406568.patch.0ff3ee0540ec@nixpkgs.nixlore.dev>
References: <406568@nixpkgs.nixlore.dev> <406568.patch.0ff3ee0540ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406568#discussion_r2212227599
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -1,71 +1,207 @@
> [...]
> +  cudaPackages,
>  }:
> -{ }
> +<package-expression>
>  ```
> -When using `callPackage`, you can choose to pass in a different variant, e.g.
> -when a different version of the toolkit suffices
> +In your package's derivation arguments, it is _strongly_ recommended the following are set:

```suggestion
In your package's derivation arguments, it is _strongly_ recommended that the following are set:
```

correct subjunctive form
