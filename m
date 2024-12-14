From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Sat, 14 Dec 2024 13:55:07 +0000
Message-ID: <364975.rc1885070582@nixpkgs.nixlore.dev>
In-Reply-To: <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1885070582
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cd-up/package.nix b/pkgs/by-name/cd/cd-up/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    cp up-core $out/bin
> +    echo "#!/usr/bin/env bash" > $out/lib/SOURCE_ME.sh
> +    $out/bin/up-core --init >> $out/lib/SOURCE_ME.sh
> +    chmod +x $out/lib/SOURCE_ME.sh
> +  '';
> +  shellHook = ''
> +    source $out/lib/SOURCE_ME.sh
> +  '';

What is this for?
