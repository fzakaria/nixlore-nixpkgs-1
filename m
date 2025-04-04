From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.textual-image: init at 0.8.2
Date: Fri, 04 Apr 2025 07:19:28 +0000
Message-ID: <393357.rc2028253971@nixpkgs.nixlore.dev>
In-Reply-To: <393357.rc2015018916@nixpkgs.nixlore.dev>
References: <393357@nixpkgs.nixlore.dev> <393357.rc2015018916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393357#discussion_r2028253971
X-GitHub-Login: gaelj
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

@ethancedwards8 is it OK for you now ?
