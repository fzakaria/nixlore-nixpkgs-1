From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Plasma 6
Date: Mon, 05 Feb 2024 18:37:09 +0000
Message-ID: <286522.rc1478720268@nixpkgs.nixlore.dev>
In-Reply-To: <286522.rc1478608188@nixpkgs.nixlore.dev>
References: <286522@nixpkgs.nixlore.dev> <286522.rc1478608188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286522#discussion_r1478720268
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/frameworks/kidletime/default.nix b/pkgs/kde/frameworks/kidletime/default.nix
> @@ -0,0 +1,13 @@
> [...]
> +  wayland-protocols,
> +  xorg,
> +}:
> +mkKdeDerivation {
> +  pname = "kidletime";
> +
> +  extraNativeBuildInputs = [pkg-config];
> +  extraBuildInputs = [qtwayland xorg.libXScrnSaver wayland-protocols];

First, but not only. The X11 session is still supported, though not recommended.
