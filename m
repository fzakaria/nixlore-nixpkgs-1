From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chrome-remote-desktop: init at 120.0.6099.24
Date: Mon, 29 Apr 2024 21:17:23 +0000
Message-ID: <283285.rc1583791042@nixpkgs.nixlore.dev>
In-Reply-To: <283285.patch.89d07dc481b4@nixpkgs.nixlore.dev>
References: <283285@nixpkgs.nixlore.dev> <283285.patch.89d07dc481b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283285#discussion_r1583791042
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chrome-remote-desktop/package.nix b/pkgs/by-name/ch/chrome-remote-desktop/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    glib
> +    gtk3
> +    libdrm
> +    libutempter
> +    mesa
> +    nss
> +    pam
> +    xorg.libX11

Any reason to not use the packages directly?
