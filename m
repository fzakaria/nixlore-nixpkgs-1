From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] comfyui: init
Date: Thu, 23 Nov 2023 20:31:52 +0000
Message-ID: <268378.rc1403708846@nixpkgs.nixlore.dev>
In-Reply-To: <268378.rc1401289369@nixpkgs.nixlore.dev>
References: <268378@nixpkgs.nixlore.dev> <268378.rc1401289369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268378#discussion_r1403708846
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6955,6 +6955,8 @@ with pkgs;
>  
>    colormake = callPackage ../development/tools/build-managers/colormake { };
>  
> +  comfyui-custom-nodes = recurseIntoAttrs (callPackage ../by-name/co/comfyui/custom-nodes.nix { });

``withRocm`` and ``withCuda`` is arguably outdated.
We should probably eventually change it to ``torch-rocm`` (or ``torch-hip``) and ``torch-cuda``.
