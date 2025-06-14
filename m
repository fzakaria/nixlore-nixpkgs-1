From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vl-convert-python: init at 1.7.0
Date: Sat, 14 Jun 2025 13:20:06 +0000
Message-ID: <397233.rc2146942088@nixpkgs.nixlore.dev>
In-Reply-To: <397233.patch.6ae1ab85e05d@nixpkgs.nixlore.dev>
References: <397233@nixpkgs.nixlore.dev> <397233.patch.6ae1ab85e05d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397233#discussion_r2146942088
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vl-convert-python/default.nix b/pkgs/development/python-modules/vl-convert-python/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  buildInputs = [ libffi ];
> +
> +  pythonImportsCheck = [ "vl_convert" ];
> +
> +  meta = {
> +    description = "Utilities for converting Vega-Lite specs from the command line and Python";
> +    license = lib.licenses.bsd3;
> +    homepage = "https://github.com/vega/vl-convert";

```suggestion
    homepage = "https://github.com/vega/vl-convert";
    changelog = "https://github.com/vega/vl-convert/releases/tag/v${version}";
```
