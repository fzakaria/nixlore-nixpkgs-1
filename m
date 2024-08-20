From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] labwc: 0.7.4 -> 0.8.0
Date: Tue, 20 Aug 2024 09:55:00 +0000
Message-ID: <335960.rc1723039229@nixpkgs.nixlore.dev>
In-Reply-To: <335960.rc1722729459@nixpkgs.nixlore.dev>
References: <335960@nixpkgs.nixlore.dev> <335960.rc1722729459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335960#discussion_r1723039229
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/labwc/package.nix b/pkgs/by-name/la/labwc/package.nix
> @@ -1,41 +1,46 @@
> [...]
> +  scdoc,
> +  stdenv,
> +  wayland,
> +  wayland-protocols,
> +  wayland-scanner,
> +  wlroots_0_18,
> +  xcbutilwm,
> +  xwayland,

The formatter is now obligatory.
