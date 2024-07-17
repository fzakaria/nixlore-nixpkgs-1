From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Wed, 17 Jul 2024 01:37:05 +0000
Message-ID: <326372.rc1680273390@nixpkgs.nixlore.dev>
In-Reply-To: <326372.rc1679228224@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.rc1679228224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1680273390
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gotenberg/package.nix b/pkgs/by-name/go/gotenberg/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    # LibreOffice needs all of these set to work properly
> +    export LIBREOFFICE_BIN_PATH=${libreoffice'}
> +    export FONTCONFIG_FILE=${fontsConf}
> +    export HOME=$(mktemp -d)
> +    export JAVA_HOME=${jre'}
> +  '';
> +
> +  checkFlags = [ "-skip=^TestChromiumBrowser_(screenshot|pdf)$" ];

Added!
