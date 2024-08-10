From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmoji: init at 0.5.1
Date: Sat, 10 Aug 2024 15:18:06 +0000
Message-ID: <333697.rc1712661628@nixpkgs.nixlore.dev>
In-Reply-To: <333697.rc1712658403@nixpkgs.nixlore.dev>
References: <333697@nixpkgs.nixlore.dev> <333697.rc1712658403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333697#discussion_r1712661628
X-GitHub-Login: AndersonTorres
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

Is there any recommendation for abolishing `xorg` this way?
