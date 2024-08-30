From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scopehal-apps: init at 0-unstable-2024-08-22
Date: Fri, 30 Aug 2024 08:42:20 +0000
Message-ID: <336646.rc1738223107@nixpkgs.nixlore.dev>
In-Reply-To: <336646.rc1734980739@nixpkgs.nixlore.dev>
References: <336646@nixpkgs.nixlore.dev> <336646.rc1734980739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336646#discussion_r1738223107
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
> @@ -0,0 +1,102 @@
> [...]
> +    vulkan-tools
> +    spirv-tools
> +    glslang
> +    shaderc
> +    ffts
> +  ];
> +
> +  enableParallelBuilding = true;

CMake already set `enableParallelBuilding = true` by default so it is not necessary.
This line should be removed and it shouldn't impact build time.
