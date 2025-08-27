From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fex: Add support for library forwarding
Date: Wed, 27 Aug 2025 07:33:00 +0000
Message-ID: <413255.rc2303127551@nixpkgs.nixlore.dev>
In-Reply-To: <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
References: <413255@nixpkgs.nixlore.dev> <413255.patch.c81e4553eb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413255#discussion_r2303127551
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
> @@ -11,8 +11,92 @@
> [...]
> +      libGL.dev
> +      wayland.dev
> +      xorg.libX11.dev
> +      xorg.libxcb.dev
> +      xorg.libXrandr.dev
> +      xorg.libXrender.dev
> +      xorg.xorgproto
> +    ];

```suggestion
    ]
    ++ libForwardingInputs;
```
