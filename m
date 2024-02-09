From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-black-colors: init at 0-unstable-2020-12-17
Date: Fri, 09 Feb 2024 21:54:04 +0000
Message-ID: <284580.rc1484840420@nixpkgs.nixlore.dev>
In-Reply-To: <284580.rc1484822942@nixpkgs.nixlore.dev>
References: <284580@nixpkgs.nixlore.dev> <284580.rc1484822942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284580#discussion_r1484840420
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-black-colors/package.nix b/pkgs/by-name/ma/material-black-colors/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/icons
> +    cp -r ${lib.concatStringsSep " " (if colorVariants != [] then colorVariants else colorVariantList)} $out/share/icons/
> +    runHook postInstall
> +  '';
> +

@h7x4 applied fix.
