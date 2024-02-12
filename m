From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.neoteroi-mkdocs: init at 1.0.4
Date: Mon, 12 Feb 2024 16:23:03 +0000
Message-ID: <285561.rc1486441599@nixpkgs.nixlore.dev>
In-Reply-To: <285561@nixpkgs.nixlore.dev>
References: <285561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285561#discussion_r1486441599
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-plugins/default.nix b/pkgs/development/python-modules/mkdocs-plugins/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-UyTlgKWdBWckI9sBL4GRQtgNHYpHpZlWVOdmdQ+7lss=";
> +  };
> +
> +  buildInputs = [
> +    setuptools
> +    hatchling

Do we really need both?
