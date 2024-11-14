From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vinput: init at 0.6.2
Date: Thu, 14 Nov 2024 15:53:48 +0000
Message-ID: <355754.rc1842465067@nixpkgs.nixlore.dev>
In-Reply-To: <355754.patch.4c455cf2c76a@nixpkgs.nixlore.dev>
References: <355754@nixpkgs.nixlore.dev> <355754.patch.4c455cf2c76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355754#discussion_r1842465067
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vinput/default.nix b/pkgs/development/python-modules/vinput/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  '';
> +
> +  build-system = [
> +    setuptools
> +    wheel
> +  ];
> +
> +  pythonImports = [

You mean `pythonImportsCheck`?
