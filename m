From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulkan-hdr-layer-kwin6: init at 0-unstable-2024-10-19
Date: Sun, 03 Nov 2024 09:37:57 +0000
Message-ID: <345805.rc1826940888@nixpkgs.nixlore.dev>
In-Reply-To: <345805.patch.f28124f58a6d@nixpkgs.nixlore.dev>
References: <345805@nixpkgs.nixlore.dev> <345805.patch.f28124f58a6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345805#discussion_r1826940888
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix b/pkgs/by-name/vu/vulkan-hdr-layer-kwin6/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +    vulkan-headers
> +    vulkan-loader
> +    libX11
> +    wayland-scanner
> +    wayland
> +  ];
> +
> +  src = fetchgit {

You could also use fetchFromGitHub, but it doesn't matter much.
