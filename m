From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] upscayl: darwin support, add darwin maintainer
Date: Sun, 19 Jan 2025 15:42:13 +0000
Message-ID: <372657.rc1921581678@nixpkgs.nixlore.dev>
In-Reply-To: <372657.patch.0d29d5e898aa@nixpkgs.nixlore.dev>
References: <372657@nixpkgs.nixlore.dev> <372657.patch.0d29d5e898aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372657#discussion_r1921581678
X-GitHub-Login: ethancedwards8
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

use finalAttrs pattern
