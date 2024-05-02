From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.attacut: init at 1.1.0-dev
Date: Thu, 02 May 2024 05:37:47 +0000
Message-ID: <307542.rc1587085812@nixpkgs.nixlore.dev>
In-Reply-To: <307542.patch.b7f4262d4070@nixpkgs.nixlore.dev>
References: <307542@nixpkgs.nixlore.dev> <307542.patch.b7f4262d4070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307542#discussion_r1587085812
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/attacut/default.nix b/pkgs/development/python-modules/attacut/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +    hash = "sha256-j7kI0HZEyoX+pFUNdFa09GG5xLHBeBhUxS6swLCGdMc=";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-deprecation-warning.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/PyThaiNLP/attacut/pull/39.patch";
> +      hash = "sha256-pIVxwitYM+7+6c2236R7GTnkgXKPVtK/SkdhGw+1Gb4=";

Please use the commit instead of PR.
