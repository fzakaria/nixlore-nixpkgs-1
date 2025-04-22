From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-defaults: init at 0.2.9
Date: Tue, 22 Apr 2025 18:26:06 +0000
Message-ID: <399279.rc2054647618@nixpkgs.nixlore.dev>
In-Reply-To: <399279.rc2053437941@nixpkgs.nixlore.dev>
References: <399279@nixpkgs.nixlore.dev> <399279.rc2053437941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399279#discussion_r2054647618
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colcon-defaults/default.nix b/pkgs/development/python-modules/colcon-defaults/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ "colcon_core" ];
> +
> +  pythonRemoveDeps = [
> +    # We use pytest-cov-stub instead (and it is not a runtime dependency anyways)
> +    "pytest-cov"
> +  ];

done
