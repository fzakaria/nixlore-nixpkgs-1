From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-package-information: init at 0.4.0
Date: Thu, 29 May 2025 09:25:24 +0000
Message-ID: <411851.rc2113569088@nixpkgs.nixlore.dev>
In-Reply-To: <411851.rc2112966561@nixpkgs.nixlore.dev>
References: <411851@nixpkgs.nixlore.dev> <411851.rc2112966561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411851#discussion_r2113569088
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-package-information/default.nix b/pkgs/development/python-modules/colcon-package-information/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  dependencies = [
> +    colcon
> +    packaging
> +  ];
> +
> +  nativeCheckInputs = [
> +    pytest-cov

done
