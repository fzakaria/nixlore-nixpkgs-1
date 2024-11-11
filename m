From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] slicer3d: init at 5.6.2
Date: Mon, 11 Nov 2024 19:18:07 +0000
Message-ID: <355116.rc1837099078@nixpkgs.nixlore.dev>
In-Reply-To: <355116.r2427983198@nixpkgs.nixlore.dev>
References: <355116@nixpkgs.nixlore.dev> <355116.r2427983198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355116#discussion_r1837099078
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/slicer3d/default.nix b/pkgs/applications/science/biology/slicer3d/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    pulseaudio
> +    cups
> +    unixODBC
> +    libxcrypt-legacy
> +    old_hwloc
> +    nss
> +    nspr
> +  ];

nit: although not required by `nixfmt`, consider adding some additional (single) newlines between attributes.
