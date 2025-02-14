From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.spectra: 0.0.11 -> 0.1.0
Date: Fri, 14 Feb 2025 03:19:50 +0000
Message-ID: <381875.rc1955503059@nixpkgs.nixlore.dev>
In-Reply-To: <381875.patch.4fd85a0e1980@nixpkgs.nixlore.dev>
References: <381875@nixpkgs.nixlore.dev> <381875.patch.4fd85a0e1980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381875#discussion_r1955503059
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colormath2/default.nix b/pkgs/development/python-modules/colormath2/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    numpy
> +  ];
> +
> +  nativeCheckInputs = [ pytestCheckHook ];
> +
> +  pythonImportsCheck = [ "colormath2" ];
> +
> +  meta = with lib; {

using `with lib;` is now discouraged as it is shown to increase eval times. Please remove it.
