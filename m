From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navicat-premium: init at 17.1.6
Date: Wed, 06 Nov 2024 12:06:51 +0000
Message-ID: <344796.rc1830907870@nixpkgs.nixlore.dev>
In-Reply-To: <344796.rc1830895915@nixpkgs.nixlore.dev>
References: <344796@nixpkgs.nixlore.dev> <344796.rc1830895915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344796#discussion_r1830907870
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/navicat-premium/package.nix b/pkgs/by-name/na/navicat-premium/package.nix
> @@ -0,0 +1,116 @@
> [...]
> +    inherit pname version;
> +    src = fetchurl {
> +      url = "https://web.archive.org/web/20241104191829if_/https://dn.navicat.com/download/navicat17-premium-en-x86_64.AppImage";
> +      hash = "sha256-ndMzGzHQ8MBt/bPRZWmP/aRo5ALGkZftYjcRirL26bM=";
> +    };
> +  };
> +in
> +stdenv.mkDerivation {

I think one benefit is that you don't need to specify all the buildInputs below, since a lot of them are provided by default.
