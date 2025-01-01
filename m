From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] veroroute: init at 2.39
Date: Wed, 01 Jan 2025 04:28:57 +0000
Message-ID: <369345.rc1900319599@nixpkgs.nixlore.dev>
In-Reply-To: <369345.patch.b448c6cf164c@nixpkgs.nixlore.dev>
References: <369345@nixpkgs.nixlore.dev> <369345.patch.b448c6cf164c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369345#discussion_r1900319599
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ve/veroroute/package.nix b/pkgs/by-name/ve/veroroute/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  ];
> +  buildInputs = [
> +    qtbase
> +  ];
> +
> +  preConfigure = ''
> +    cd Src/
> +  '';

Set sourceRoot instead
