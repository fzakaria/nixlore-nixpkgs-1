From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] astroterm: init at 1.0.4, maintainers: add da-luce
Date: Mon, 13 Jan 2025 01:22:08 +0000
Message-ID: <373316.rc1912588791@nixpkgs.nixlore.dev>
In-Reply-To: <373316.patch.ae625955d527@nixpkgs.nixlore.dev>
References: <373316@nixpkgs.nixlore.dev> <373316.patch.ae625955d527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373316#discussion_r1912588791
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/as/astroterm/package.nix b/pkgs/by-name/as/astroterm/package.nix
> @@ -0,0 +1,72 @@
> [...]
> +  };
> +
> +  bsc5File = fetchurl {
> +    url = "http://tdc-www.harvard.edu/catalogs/BSC5";
> +    sha256 = "e471d02eaf4eecb61c12f879a1cb6432ba9d7b68a9a8c5654a1eb42a0c8cc340";
> +  };
> +
> +  mesonFlags = [ "-Dprefer_static=false" ];

Ideally, Nix builds produce statically linked binaries. Why are we disabling this?
