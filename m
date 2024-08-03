From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinytag: init at 1.10.1
Date: Sat, 03 Aug 2024 08:52:47 +0000
Message-ID: <331372.rc1702633928@nixpkgs.nixlore.dev>
In-Reply-To: <331372.rc1699305149@nixpkgs.nixlore.dev>
References: <331372@nixpkgs.nixlore.dev> <331372.rc1699305149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331372#discussion_r1702633928
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tinytag/default.nix b/pkgs/development/python-modules/tinytag/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  preConfigure = ''
> +    mkdir -p .github
> +    touch .github/{README.md,LICENSE}
> +  '';

That package might have an unnecessary and strange build process.
