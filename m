From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.azure-mgmt-automation: init at 1.0.0
Date: Tue, 29 Oct 2024 15:37:46 +0000
Message-ID: <352108.rc1821082073@nixpkgs.nixlore.dev>
In-Reply-To: <352108.patch.193498f4bacf@nixpkgs.nixlore.dev>
References: <352108@nixpkgs.nixlore.dev> <352108.patch.193498f4bacf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352108#discussion_r1821082073
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/azure-mgmt-automation/default.nix b/pkgs/development/python-modules/azure-mgmt-automation/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  azure-common,
> +  azure-mgmt-core,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "azure-mgmt-automation";
> +  version = "1.0.0";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```

and add `build-system = [ setuptools ];`
