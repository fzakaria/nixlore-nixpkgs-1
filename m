From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.qtile-bonsai: init at 0.4.0
Date: Tue, 26 Nov 2024 08:17:49 +0000
Message-ID: <356700.rc1858016109@nixpkgs.nixlore.dev>
In-Reply-To: <356700.patch.b8fe6def7873@nixpkgs.nixlore.dev>
References: <356700@nixpkgs.nixlore.dev> <356700.patch.b8fe6def7873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356700#discussion_r1858016109
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtile-bonsai/default.nix b/pkgs/development/python-modules/qtile-bonsai/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  disabledTestPaths = [
> +    # Needs a running DBUS
> +    "tests/integration/test_layout.py"
> +    "tests/integration/test_widget.py"
> +  ];
> +
> +  pythonImportCheck = [ "qtile-bonsai" ];

Pretty sure it's snake_case (I'm not even sure if Python allows hyphens in module names)
```suggestion
  pythonImportCheck = [ "qtile_bonsai" ];
```
