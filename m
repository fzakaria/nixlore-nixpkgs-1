From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navicat-premium: init at 17.1.6
Date: Sun, 27 Oct 2024 21:34:42 +0000
Message-ID: <344796.rc1818186943@nixpkgs.nixlore.dev>
In-Reply-To: <344796.rc1818137347@nixpkgs.nixlore.dev>
References: <344796@nixpkgs.nixlore.dev> <344796.rc1818137347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344796#discussion_r1818186943
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navicat-premium/package.nix b/pkgs/by-name/na/navicat-premium/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +  libxkbcommon,
> +  libselinux,
> +}:
> +let
> +  pname = "navicat-premium";
> +  version = "17.1.3";
> +  src = fetchurl {
> +    url = "https://dn.navicat.com/download/navicat17-premium-en-x86_64.AppImage";

I've uploaded the AppImage here: `https://fliegendewurst.eu/archive/navicat17.1.3-premium-en-x86_64.AppImage`. But I don't think it's really suitable for nixpkgs. I suppose something similar was done in #350557, but not merged.
