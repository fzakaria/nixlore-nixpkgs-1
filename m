From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lvtk: 1.2.0 -> 1.2.0-unstable-2024-11-06
Date: Tue, 19 Nov 2024 21:33:00 +0000
Message-ID: <356644.rc1849083388@nixpkgs.nixlore.dev>
In-Reply-To: <356644.patch.a3e0c8cd6e93@nixpkgs.nixlore.dev>
References: <356644@nixpkgs.nixlore.dev> <356644.patch.a3e0c8cd6e93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356644#discussion_r1849083388
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pu/pugl/package.nix b/pkgs/by-name/pu/pugl/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +    vulkan-headers
> +    xorg.libXext
> +    cairo
> +    sphinxygen
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/lv2lv/pugl";

that's a 404 for me
