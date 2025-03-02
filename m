From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 19:11:08 +0000
Message-ID: <385636.rc1976695119@nixpkgs.nixlore.dev>
In-Reply-To: <385636.rc1976693378@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev> <385636.rc1976693378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#discussion_r1976695119
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video2x/package.nix b/pkgs/by-name/vi/video2x/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    hash = "sha256-0+oudxABQxwLHZFueoPkYlofUOzMUSd0dOhRXOdxrcA=";
> +  };
> +  librife-ncnn-vulkan = fetchFromGitHub {
> +    owner = "k4yt3x";
> +    repo = "librife-ncnn-vulkan";
> +    rev = "3f7bcb44f38b2acda6fa5e575a6d12517ac16b94";
> +    hash = "sha256-tlRLUSmPz4H81TGkvcEUsJeQbxi+CRaQhCKmUl0JZi4=";
> +  };

Is there a way to fetch submodules partially, i.e. I would only need those lib*-ncnn-vulkan repos?
