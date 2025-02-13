From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcosmicAppHook: init
Date: Thu, 13 Feb 2025 13:42:20 +0000
Message-ID: <380312.rc1954524445@nixpkgs.nixlore.dev>
In-Reply-To: <380312.rc1954466127@nixpkgs.nixlore.dev>
References: <380312@nixpkgs.nixlore.dev> <380312.rc1954466127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380312#discussion_r1954524445
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +      xorg.libX11
> +      xorg.libXcursor
> +      xorg.libXi
> +      xorg.libxcb
> +    ]
> +    ++ lib.optionals (!stdenv.isDarwin) [
> +      wayland
> +      vulkan-loader

You forgot to re-order those ;)
