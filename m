From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monitorcontrol: init at 3.1.0
Date: Fri, 29 Dec 2023 10:01:00 +0000
Message-ID: <277472.rc1438127187@nixpkgs.nixlore.dev>
In-Reply-To: <277472.patch.a3ec62e683c5@nixpkgs.nixlore.dev>
References: <277472@nixpkgs.nixlore.dev> <277472.patch.a3ec62e683c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277472#discussion_r1438127187
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/monitorcontrol/default.nix b/pkgs/development/python-modules/monitorcontrol/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +, pytestCheckHook
> +, voluptuous
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "monitorcontrol";
> +  version = "3.1.0";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
Could you please use `pyproject = true;` instead?
https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
