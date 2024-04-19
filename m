From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlpui: init at 1.6.5
Date: Fri, 19 Apr 2024 18:52:23 +0000
Message-ID: <305278.rc1572784578@nixpkgs.nixlore.dev>
In-Reply-To: <305278.rc1572659120@nixpkgs.nixlore.dev>
References: <305278@nixpkgs.nixlore.dev> <305278.rc1572659120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305278#discussion_r1572784578
X-GitHub-Login: Aleksanaa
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

> is there a good way to tell how often things are being wrapped to prevent double wraps?

No, sadly, currently the wrapper logic inside Nixpkgs is quite dumb. RFC 0075 tried to address this, with no luck.
