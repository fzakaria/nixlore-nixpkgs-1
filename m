From: "tmssngr" <tmssngr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] smartsynchronize: init at 4.6.0
Date: Tue, 08 Apr 2025 08:57:13 +0000
Message-ID: <390039.rc2032728930@nixpkgs.nixlore.dev>
In-Reply-To: <390039.rc2031722430@nixpkgs.nixlore.dev>
References: <390039@nixpkgs.nixlore.dev> <390039.rc2031722430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390039#discussion_r2032728930
X-GitHub-Login: tmssngr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/smartsynchronize/package.nix b/pkgs/by-name/sm/smartsynchronize/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    sed -i $out/bin/smartsynchronize \
> +      -e '1i#!/bin/bash'
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    sed -i '/ --login/d' bin/smartsynchronize.sh

Unfortunately, I can't, because I'm not yet experienced enough with nix packages. I just copied the major part of the file from the `smartgit` package.
