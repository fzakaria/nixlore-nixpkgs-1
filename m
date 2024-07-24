From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpsoffice-365: init at 12.8.2.17001
Date: Wed, 24 Jul 2024 05:05:51 +0000
Message-ID: <329296.rc1689132294@nixpkgs.nixlore.dev>
In-Reply-To: <329296.patch.715e558c85fd@nixpkgs.nixlore.dev>
References: <329296@nixpkgs.nixlore.dev> <329296.patch.715e558c85fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329296#discussion_r1689132294
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wp/wpsoffice-365/package.nix b/pkgs/by-name/wp/wpsoffice-365/package.nix
> @@ -0,0 +1,181 @@
> [...]
> +        --replace /opt/kingsoft/wps-office $prefix
> +    done
> +    for i in $out/share/applications/*;do
> +      substituteInPlace $i \
> +        --replace /usr/bin $out/bin
> +    done
> +    # WPS 365 specific
> +    if [ -f $out/opt/xiezuo/xiezuo ]; then

don't need check this as a separate package
