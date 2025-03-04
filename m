From: "corbinwunderlich" <corbinwunderlich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rename virtualglLib to virtualgl
Date: Tue, 04 Mar 2025 21:38:49 +0000
Message-ID: <387038.rc1980272578@nixpkgs.nixlore.dev>
In-Reply-To: <387038.rc1979928224@nixpkgs.nixlore.dev>
References: <387038@nixpkgs.nixlore.dev> <387038.rc1979928224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387038#discussion_r1980272578
X-GitHub-Login: corbinwunderlich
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

I'm sorry, that is an example. Why should I remove it though? It's not "bloat". If you would like a better example, please come up with one, since I probably couldn't
