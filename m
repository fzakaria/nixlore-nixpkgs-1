From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cudaPackages.cuda-samples: misc bumps and fixups
Date: Thu, 09 Nov 2023 14:49:47 +0000
Message-ID: <266115.rc1388116748@nixpkgs.nixlore.dev>
In-Reply-To: <266115.rc1386110818@nixpkgs.nixlore.dev>
References: <266115@nixpkgs.nixlore.dev> <266115.rc1386110818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266115#discussion_r1388116748
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/cuda/cuda-samples/generic.nix b/pkgs/test/cuda/cuda-samples/generic.nix
> @@ -1,31 +1,46 @@
> [...]
>    };
>  
> -  nativeBuildInputs = [ pkg-config addOpenGLRunpath glfw3 freeimage ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    autoAddOpenGLRunpathHook
> +    glfw3
> +    freeimage

Resolved in 83d5298d37fd77d812787950f0e16a16b5ecf1bb
