From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.ipydatagrid: init
Date: Thu, 24 Apr 2025 15:32:45 +0000
Message-ID: <401469.rc2058734436@nixpkgs.nixlore.dev>
In-Reply-To: <401469.patch.a104d1010cc1@nixpkgs.nixlore.dev>
References: <401469@nixpkgs.nixlore.dev> <401469.patch.a104d1010cc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401469#discussion_r2058734436
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipydatagrid/default.nix b/pkgs/development/python-modules/ipydatagrid/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  meta = {
> +    description = "Fast Datagrid widget for the Jupyter Notebook and JupyterLab";
> +    homepage = "https://github.com/jupyter-widgets/ipydatagrid";

```suggestion
    homepage = "https://github.com/jupyter-widgets/ipydatagrid";
    changelog = "https://github.com/jupyter-widgets/ipydatagrid/releases/tag/${version}";
```
