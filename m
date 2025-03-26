From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrock: init at 1.1.2
Date: Wed, 26 Mar 2025 03:29:05 +0000
Message-ID: <393275.rc2013329929@nixpkgs.nixlore.dev>
In-Reply-To: <393275.patch.9e42f69919c8@nixpkgs.nixlore.dev>
References: <393275@nixpkgs.nixlore.dev> <393275.patch.9e42f69919c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393275#discussion_r2013329929
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xr/xrock/package.nix b/pkgs/by-name/xr/xrock/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [ libusb1 ];
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp xrock $out/bin
> +  '';

shouldn't be necessary. I think nix will install these in the right place for you.
