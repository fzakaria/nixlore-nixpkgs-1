From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dopewars: init at 1.6.2
Date: Sat, 27 Jan 2024 00:25:58 +0000
Message-ID: <281805.rc1468257519@nixpkgs.nixlore.dev>
In-Reply-To: <281805.rc1468219691@nixpkgs.nixlore.dev>
References: <281805@nixpkgs.nixlore.dev> <281805.rc1468219691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281805#discussion_r1468257519
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dopewars/package.nix b/pkgs/by-name/do/dopewars/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  patchPhase = ''
> +  sed -i 's/chmod 2755/chmod 755/' ./src/Makefile.am
> +  '';
> +
> +  preConfigure = ''
> +    ./autogen.sh
> +  '';
> +

Thank you!
