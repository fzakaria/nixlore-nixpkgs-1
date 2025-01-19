From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upscayl: darwin support, add darwin maintainer
Date: Sun, 19 Jan 2025 16:41:01 +0000
Message-ID: <372657.rc1921591484@nixpkgs.nixlore.dev>
In-Reply-To: <372657.rc1921581664@nixpkgs.nixlore.dev>
References: <372657@nixpkgs.nixlore.dev> <372657.rc1921581664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372657#discussion_r1921591484
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upscayl/darwin.nix b/pkgs/by-name/up/upscayl/darwin.nix
> @@ -0,0 +1,33 @@
> [...]
> +  unzip,
> +  makeWrapper,
> +
> +  pname,
> +  version,
> +  meta,
> +  src,
> +}:

Could you please elaborate on this?

This is a common pattern to separate non-nixpkgs inputs
