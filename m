From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdfrw2: init at 0.5.0
Date: Thu, 18 Jan 2024 20:12:01 +0000
Message-ID: <264615.rc1457932195@nixpkgs.nixlore.dev>
In-Reply-To: <264615.patch.9104ad473f80@nixpkgs.nixlore.dev>
References: <264615@nixpkgs.nixlore.dev> <264615.patch.9104ad473f80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264615#discussion_r1457932195
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfrw2/default.nix b/pkgs/development/python-modules/pdfrw2/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, buildPythonPackage, fetchPypi }:
> +
> +buildPythonPackage rec {
> +  pname = "pdfrw2";
> +  version = "0.5.0";

```suggestion
  version = "0.5.0";
  pyproject = true;
```
