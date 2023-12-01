From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libplacebo: 5.264.1 -> 6.338.1
Date: Fri, 01 Dec 2023 14:09:03 +0000
Message-ID: <269415.rc1412148486@nixpkgs.nixlore.dev>
In-Reply-To: <269415.patch.e2c74eb96df0@nixpkgs.nixlore.dev>
References: <269415@nixpkgs.nixlore.dev> <269415.patch.e2c74eb96df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269415#discussion_r1412148486
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libplacebo/5.nix b/pkgs/development/libraries/libplacebo/5.nix
> @@ -0,0 +1,77 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    vulkan-loader
> +    shaderc
> +    lcms2
> +    libGL
> +    xorg.libX11

I know it is just a copy-paste, so I leave this as a single comment:
```suggestion
    libX11
```
