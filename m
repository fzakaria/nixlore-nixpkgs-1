From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.curvefitgui: init at 0-unstable-2021-08-25
Date: Tue, 04 Jun 2024 12:17:58 +0000
Message-ID: <317144.rc1625901520@nixpkgs.nixlore.dev>
In-Reply-To: <317144.patch.f8aa989a5571@nixpkgs.nixlore.dev>
References: <317144@nixpkgs.nixlore.dev> <317144.patch.f8aa989a5571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317144#discussion_r1625901520
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curvefitgui/default.nix b/pkgs/development/python-modules/curvefitgui/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    pyqt5
> +    matplotlib
> +  ];
> +
> +  pythonImportsCheck = [ "curvefitgui" ];
> +
> +  meta = with lib; {
> +    description = "";

```suggestion
    description = "Graphical interface to the non-linear curvefit function scipy.optimise.curve_fit";
```
