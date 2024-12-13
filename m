From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] touche: init at 2.0.14
Date: Fri, 13 Dec 2024 20:52:13 +0000
Message-ID: <364692.rc1884530122@nixpkgs.nixlore.dev>
In-Reply-To: <364692.rc1884165255@nixpkgs.nixlore.dev>
References: <364692@nixpkgs.nixlore.dev> <364692.rc1884165255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364692#discussion_r1884530122
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/touche/package.nix b/pkgs/by-name/to/touche/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +  gtk3,
> +  python3,
> +  wrapGAppsHook4,
> +
> +  libadwaita,
> +  xorg,
> +}:
> +let

Too small a nit to worth anything IMHO
