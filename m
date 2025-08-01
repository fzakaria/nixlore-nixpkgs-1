From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.viser: init at 1.0.0, python3Packages.yourdfpy: init at 0.0.58, python3Packages.plyfile: 1.0.2 -> 1.1.2, python3Packages.robot-descriptions: init at 1.2.0
Date: Fri, 01 Aug 2025 12:46:43 +0000
Message-ID: <421548.rc2247890905@nixpkgs.nixlore.dev>
In-Reply-To: <421548.patch.7857db2765e6@nixpkgs.nixlore.dev>
References: <421548@nixpkgs.nixlore.dev> <421548.patch.7857db2765e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421548#discussion_r2247890905
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/viser/default.nix b/pkgs/development/python-modules/viser/default.nix
> @@ -0,0 +1,155 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "viser"
> +  ];
> +
> +  passthru.updateScript = nix-update-script { };
> +

```suggestion
```
This is not needed for python packages.
