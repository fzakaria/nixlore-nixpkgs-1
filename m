From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textual-image: init at 0.8.2
Date: Wed, 26 Mar 2025 21:24:23 +0000
Message-ID: <393357.rc2015018916@nixpkgs.nixlore.dev>
In-Reply-To: <393357.patch.5336a918dfca@nixpkgs.nixlore.dev>
References: <393357@nixpkgs.nixlore.dev> <393357.patch.5336a918dfca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393357#discussion_r2015018916
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/textual-image/default.nix b/pkgs/development/python-modules/textual-image/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  dependencies = [
> +    pillow
> +    rich
> +  ];
> +
> +  pythonImportsCheck = [ "textual_image" ];
> +

add pytestCheckHook please
