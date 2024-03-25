From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graphicsmagick: 1.3.42 -> 1.3.43
Date: Mon, 25 Mar 2024 13:34:24 +0000
Message-ID: <298535.rc1537609068@nixpkgs.nixlore.dev>
In-Reply-To: <298535.rc1537034174@nixpkgs.nixlore.dev>
References: <298535@nixpkgs.nixlore.dev> <298535.rc1537034174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298535#discussion_r1537609068
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphicsmagick/package.nix b/pkgs/by-name/gr/graphicsmagick/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    url = "mirror://sourceforge/graphicsmagick/GraphicsMagick-${finalAttrs.version}.tar.xz";
> +    hash = "sha256-K4hYBzLNfkCdniLGEWI4vvSuBvzaEUUb8z0ln5y/OZ8=";
> +  };
> +
> +  outputs = [ "out" "man" ];
> +
> +  patches = [
> +    ./001-disable-popen.patch

The name is self-explanatory.

Also, I don't know what is the status on commenting `patches` - very few people put it and many complain with the typical "where is it in the manual?", it quickly becomes tiresome...

Further, the code had no comments before, I merely changed its name to include the numbering.
