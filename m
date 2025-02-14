From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages: dash-bootstrap-templates: init at 1.3.0
Date: Fri, 14 Feb 2025 08:14:53 +0000
Message-ID: <381652.rc1955720602@nixpkgs.nixlore.dev>
In-Reply-To: <381652.patch.b99fa6e0290e@nixpkgs.nixlore.dev>
References: <381652@nixpkgs.nixlore.dev> <381652.patch.b99fa6e0290e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381652#discussion_r1955720602
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-bootstrap-templates/default.nix b/pkgs/development/python-modules/dash-bootstrap-templates/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    dash-bootstrap-components
> +    numpy
> +  ];
> +
> +  pythonImportsCheck = [ "dash_bootstrap_templates" ];
> +
> +  meta = {
> +    description = "A collection of 52 Plotly figure templates with a Bootstrap theme.";

```suggestion
    description = "A collection of 52 Plotly figure templates with a Bootstrap theme";
```
https://nixos.org/manual/nixpkgs/unstable/#var-meta-description
