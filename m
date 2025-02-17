From: "Lurkki14" <Lurkki14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pysigma-backend-loki: init at 0.12.3
Date: Mon, 17 Feb 2025 13:26:42 +0000
Message-ID: <382768.rc1958239116@nixpkgs.nixlore.dev>
In-Reply-To: <382768.patch.7de5a08d36a5@nixpkgs.nixlore.dev>
References: <382768@nixpkgs.nixlore.dev> <382768.patch.7de5a08d36a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382768#discussion_r1958239116
X-GitHub-Login: Lurkki14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysigma-backend-loki/default.nix b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pytestCheckHook,
> +  pythonOlder,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pysigma-backend-loki";
> +  version = "0.12.3";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```

https://nixos.org/manual/nixpkgs/stable/#buildpythonpackage-parameters
