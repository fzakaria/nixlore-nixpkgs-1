From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyghidra: init at 2.1.0
Date: Thu, 29 May 2025 00:32:15 +0000
Message-ID: <411904.rc2112966034@nixpkgs.nixlore.dev>
In-Reply-To: <411904.patch.ffc18b08085f@nixpkgs.nixlore.dev>
References: <411904@nixpkgs.nixlore.dev> <411904.patch.ffc18b08085f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411904#discussion_r2112966034
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyghidra/default.nix b/pkgs/development/python-modules/pyghidra/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  build-system = [ setuptools ];
> +
> +  dependencies = [ jpype1 ];
> +
> +  pythonImportsCheck = [ "pyghidra" ];
> +
> +  meta = with lib; {

remove with lib; as it increases eval times
