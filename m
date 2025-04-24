From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.csaps: init at 1.3.2
Date: Thu, 24 Apr 2025 15:34:42 +0000
Message-ID: <401477.rc2058737567@nixpkgs.nixlore.dev>
In-Reply-To: <401477.patch.499ac361bb10@nixpkgs.nixlore.dev>
References: <401477@nixpkgs.nixlore.dev> <401477.patch.499ac361bb10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401477#discussion_r2058737567
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/csaps/default.nix b/pkgs/development/python-modules/csaps/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "csaps" ];
> +
> +  meta = {
> +    description = "Cubic spline approximation (smoothing)";
> +    homepage = "https://github.com/espdev/csaps";

```suggestion
    homepage = "https://github.com/espdev/csaps";
    changelog = "https://github.com/espdev/csaps/blob/v${version}/CHANGELOG.md";
```
