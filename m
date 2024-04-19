From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlpui: init at 1.6.5
Date: Fri, 19 Apr 2024 17:56:44 +0000
Message-ID: <305278.rc1572725198@nixpkgs.nixlore.dev>
In-Reply-To: <305278.rc1572659120@nixpkgs.nixlore.dev>
References: <305278@nixpkgs.nixlore.dev> <305278.rc1572659120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305278#discussion_r1572725198
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tl/tlpui/package.nix b/pkgs/by-name/tl/tlpui/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    gtk3
> +    pciutils
> +    python3Packages.pycairo
> +    python3Packages.pygobject3
> +    python3Packages.pyyaml
> +    usbutils
> +  ];
> +

Interesting. I addessed this, but is there a good way to tell how often things are being wrapped to prevent double wraps?
