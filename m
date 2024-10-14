From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: update the CUDA section with how to use the `nvidia-container-toolkit`
Date: Mon, 14 Oct 2024 19:59:47 +0000
Message-ID: <344188.rc1800007634@nixpkgs.nixlore.dev>
In-Reply-To: <344188.patch.71155764076b@nixpkgs.nixlore.dev>
References: <344188@nixpkgs.nixlore.dev> <344188.patch.71155764076b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344188#discussion_r1800007634
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/cuda.section.md b/doc/languages-frameworks/cuda.section.md
> @@ -149,3 +149,104 @@ All new projects should use the CUDA redistributables available in [`cudaPackage
>  | Find libraries | `buildPhase` or `patchelf` | Missing dependency on a `lib` or `static` output | Add the missing dependency | The `lib` or `static` output typically contain the libraries |
>  
>  In the scenario you are unable to run the resulting binary: this is arguably the most complicated as it could be any combination of the previous reasons. This type of failure typically occurs when a library attempts to load or open a library it depends on that it does not declare in its `DT_NEEDED` section. As a first step, ensure that dependencies are patched with [`autoAddDriverRunpath`](https://search.nixos.org/packages?channel=unstable&type=packages&query=autoAddDriverRunpath). Failing that, try running the application with [`nixGL`](https://github.com/guibou/nixGL) or a similar wrapper tool. If that works, it likely means that the application is attempting to load a library that is not in the `RPATH` or `RUNPATH` of the binary.
> +
> +## Running Docker or Podman containers with CUDA support {#running-docker-or-podman-containers-with-cuda-support}

Might as well use a shorter anchor, like `#cuda-docker-podman` or something
