From: "PassiveLemon" <PassiveLemon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wivrn: init at 0.12
Date: Wed, 06 Mar 2024 21:30:42 +0000
Message-ID: <293058.rc1515180466@nixpkgs.nixlore.dev>
In-Reply-To: <293058.rc1515176244@nixpkgs.nixlore.dev>
References: <293058@nixpkgs.nixlore.dev> <293058.rc1515176244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293058#discussion_r1515180466
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wivrn/package.nix b/pkgs/by-name/wi/wivrn/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  buildInputs = [
> +    avahi
> +    boost
> +    cudaPackages.cuda_cudart
> +    eigen
> +    ffmpeg
> +    freetype
> +    git

At some point when making the package, I got an error about missing git but I tested it and it doesn't seem to be used so I'll remove it.
