From: "honnip" <honnip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alexandria: init at 0.12
Date: Thu, 03 Oct 2024 08:30:24 +0000
Message-ID: <345926.rc1785836929@nixpkgs.nixlore.dev>
In-Reply-To: <345926.patch.975bf7a1f504@nixpkgs.nixlore.dev>
References: <345926@nixpkgs.nixlore.dev> <345926.patch.975bf7a1f504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345926#discussion_r1785836929
X-GitHub-Login: honnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alexandria/package.nix b/pkgs/by-name/al/alexandria/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +  buildInputs = [
> +    openssl
> +    webkitgtk
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/app $out/bin/alexandria

This is not needed anymore - this causes a build failure
