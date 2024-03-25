From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graphicsmagick: 1.3.42 -> 1.3.43
Date: Mon, 25 Mar 2024 14:14:42 +0000
Message-ID: <298535.rc1537667552@nixpkgs.nixlore.dev>
In-Reply-To: <298535.rc1537034174@nixpkgs.nixlore.dev>
References: <298535@nixpkgs.nixlore.dev> <298535.rc1537034174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298535#discussion_r1537667552
X-GitHub-Login: drupol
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

Thanks for adding a comment. I added the flag `security`, hope it's OK.
