From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] polypane: init at 25.0.1
Date: Sun, 13 Jul 2025 23:44:46 +0000
Message-ID: <424933.rc2203630525@nixpkgs.nixlore.dev>
In-Reply-To: <424933.patch.74fc31122713@nixpkgs.nixlore.dev>
References: <424933@nixpkgs.nixlore.dev> <424933.patch.74fc31122713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424933#discussion_r2203630525
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polypane/package.nix b/pkgs/by-name/po/polypane/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +let
> +  pname = "polypane";
> +  version = "25.0.1";
> +
> +  src = fetchurl {
> +    url = "https://github.com/firstversionist/${pname}/releases/download/v${version}/${pname}-${version}.AppImage";

https://github.com/NixOS/nixpkgs/issues/277994
