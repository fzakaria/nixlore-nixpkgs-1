From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rename virtualglLib to virtualgl
Date: Tue, 04 Mar 2025 17:41:37 +0000
Message-ID: <387038.rc1979928224@nixpkgs.nixlore.dev>
In-Reply-To: <387038.patch.83a3a309878f@nixpkgs.nixlore.dev>
References: <387038@nixpkgs.nixlore.dev> <387038.patch.83a3a309878f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387038#discussion_r1979928224
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/virtualgl/default.nix b/pkgs/tools/X11/virtualgl/default.nix
> @@ -1,46 +1,95 @@
> [...]
> +  xorg,
> +  opencl-headers,
> +  opencl-clhpp,
> +  ocl-icd,
>    addDriverRunpath,
> +  vulkan-loader,
> +  makeWrapper,
> +  customLibraries ? [ ], # If a program complains about missing graphics libraries, like vulkan-loader, override the package and add it to this list

but we already have vulkan-loader. I don't think we need that flag right now.
