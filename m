From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] material-black-colors: init at 0-unstable-2020-12-17
Date: Fri, 09 Feb 2024 20:54:54 +0000
Message-ID: <284580.rc1484794142@nixpkgs.nixlore.dev>
In-Reply-To: <284580.rc1484786222@nixpkgs.nixlore.dev>
References: <284580@nixpkgs.nixlore.dev> <284580.rc1484786222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284580#discussion_r1484794142
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/material-black-colors/package.nix b/pkgs/by-name/ma/material-black-colors/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +    runHook preInstall
> +    mkdir -p $out/share/icons
> +    ${if colorVariants != [] then ''
> +      cp -r ${lib.concatStringsSep " " colorVariants} $out/share/icons/
> +    ''
> +    else ''
> +      cp -rf ${lib.concatStringsSep " " colorVariantList} $out/share/icons/
> +    ''}

@h7x4 fixed.
