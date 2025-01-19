From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upscayl: darwin support, add darwin maintainer
Date: Sun, 19 Jan 2025 16:43:52 +0000
Message-ID: <372657.rc1921591856@nixpkgs.nixlore.dev>
In-Reply-To: <372657.rc1921581678@nixpkgs.nixlore.dev>
References: <372657@nixpkgs.nixlore.dev> <372657.rc1921581678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372657#discussion_r1921591856
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upscayl/darwin.nix b/pkgs/by-name/up/upscayl/darwin.nix
> @@ -0,0 +1,33 @@
> [...]
> +  makeWrapper,
> +
> +  pname,
> +  version,
> +  meta,
> +  src,
> +}:
> +stdenvNoCC.mkDerivation {

It would also be great to elaborate on this - I would use it to replace `rec` if I had it, but in this case I don't need finalAttrs?
