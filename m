From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazysql: init at 0.1.8
Date: Sat, 15 Jun 2024 21:03:59 +0000
Message-ID: <303238.rc1641511890@nixpkgs.nixlore.dev>
In-Reply-To: <303238.patch.abe27b541cbc@nixpkgs.nixlore.dev>
References: <303238@nixpkgs.nixlore.dev> <303238.patch.abe27b541cbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303238#discussion_r1641511890
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazysql/package.nix b/pkgs/by-name/la/lazysql/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +    rev = "v${version}";
> +    hash = "sha256-yPf9/SM4uET/I8FsDU1le9JgxELu0DR9k7mv8PnBwvQ=";
> +  };
> +
> +  vendorHash = "sha256-tgD6qoCVC1ox15VPJWVvhe4yg3R81ktMuW2dsaU69rY=";
> +
> +  buildInputs = [
> +    xorg.libX11

Just a quick question about this - I saw the upstream issue about this. Do you know whether the package unconditionally needs libX11, or if it's possible to build without it on macos?
