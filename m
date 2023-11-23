From: "fazo96" <fazo96@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Thu, 23 Nov 2023 20:34:02 +0000
Message-ID: <268378.rc1403709746@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1401276274@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1401276274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1403709746
X-GitHub-Login: fazo96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comfyui/custom-nodes.nix b/pkgs/by-name/co/comfyui/custom-nodes.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +    src = fetchFromGitHub {
> +      owner = "ssitu";
> +      repo = "ComfyUI_UltimateSDUpscale";
> +      rev = "6ea48202a76ccf5904ddfa85f826efa80dd50520";
> +      hash = "sha256-fUZ0AO+LARa+x30Iu+8jvEDun4T3f9G0DOlB2XNxY9Q=";
> +      fetchSubmodules = true;
> +    };

I might need some help to figure out where I can define the `mkConfyUICustomNodes` function so that I can then import it from the `.nix` file that defines each custom node.
