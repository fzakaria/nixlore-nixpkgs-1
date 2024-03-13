From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Nvtop 3.10 + refactoring
Date: Wed, 13 Mar 2024 05:54:44 +0000
Message-ID: <291305.rc1522566867@nixpkgs.nixlore.dev>
In-Reply-To: <291305.patch.7c3a73841842@nixpkgs.nixlore.dev>
References: <291305@nixpkgs.nixlore.dev> <291305.patch.7c3a73841842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291305#discussion_r1522566867
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/nvtop/build-nvtop.nix b/pkgs/tools/system/nvtop/build-nvtop.nix
> @@ -0,0 +1,97 @@
> [...]
> +  meta = with lib; {
> +    description = "A (h)top like task monitor for AMD, Adreno, Intel and NVIDIA GPUs";
> +    longDescription = ''
> +      Nvtop stands for Neat Videocard TOP, a (h)top like task monitor for AMD, Adreno, Intel and NVIDIA GPUs.
> +      It can handle multiple GPUs and print information about them in a htop familiar way.
> +    '';
> +    homepage = "https://github.com/Syllo/nvtop";
> +    changelog = "https://github.com/Syllo/nvtop/releases/tag/${version}";

```suggestion
    changelog = "https://github.com/Syllo/nvtop/releases/tag/${finalAttrs.version}";
```
