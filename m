From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages: dash-bootstrap-templates: init at 1.3.0
Date: Fri, 14 Feb 2025 12:05:08 +0000
Message-ID: <381652.rc1956042303@nixpkgs.nixlore.dev>
In-Reply-To: <381652.patch.b99fa6e0290e@nixpkgs.nixlore.dev>
References: <381652@nixpkgs.nixlore.dev> <381652.patch.b99fa6e0290e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381652#discussion_r1956042303
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-bootstrap-templates/default.nix b/pkgs/development/python-modules/dash-bootstrap-templates/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "dash-bootstrap-templates";
> +  version = "1.3.0";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "AnnMarieW";
> +    repo = pname;

```suggestion
    repo = "ash-bootstrap-templates";
```
Please, do not re-use `pname` here.
