From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-defaults: init at 0.2.9
Date: Wed, 23 Apr 2025 13:53:41 +0000
Message-ID: <399279.rc2056114980@nixpkgs.nixlore.dev>
In-Reply-To: <399279.rc2055817653@nixpkgs.nixlore.dev>
References: <399279@nixpkgs.nixlore.dev> <399279.rc2055817653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399279#discussion_r2056114980
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-defaults/default.nix b/pkgs/development/python-modules/colcon-defaults/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "colcon_defaults" ];
> +
> +  pythonRemoveDeps = [
> +    "pytest-cov"
> +  ];
> +

done
