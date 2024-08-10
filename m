From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmoji: init at 0.5.1
Date: Sat, 10 Aug 2024 15:46:47 +0000
Message-ID: <333697.rc1712665588@nixpkgs.nixlore.dev>
In-Reply-To: <333697.rc1712658403@nixpkgs.nixlore.dev>
References: <333697@nixpkgs.nixlore.dev> <333697.rc1712658403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333697#discussion_r1712665588
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xm/xmoji/package.nix b/pkgs/by-name/xm/xmoji/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  pkg-config,
> +  fontconfig,
> +  harfbuzz,
> +  libpng,
> +  xorg,

Makes it easier to override, as you don't have to override the whole package set.
And CI complained about formatting, which was obviated by not passing xorg at all.
