From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nocturne: unstable-2022-10-15 -> unstable-2024-06-19
Date: Sat, 01 Mar 2025 14:01:46 +0000
Message-ID: <381868.rc1976425741@nixpkgs.nixlore.dev>
In-Reply-To: <381868.patch.8fc2e1d5df99@nixpkgs.nixlore.dev>
References: <381868@nixpkgs.nixlore.dev> <381868.patch.8fc2e1d5df99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381868#discussion_r1976425741
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nocturne/default.nix b/pkgs/development/python-modules/nocturne/default.nix
> @@ -10,18 +10,18 @@
> [...]
> +  setuptools,
>  }:
>  
>  buildPythonPackage rec {
>    pname = "nocturne";
> -  version = "unstable-2022-10-15";
> -  format = "setuptools";
> +  version = "unstable-2024-06-19";

```suggestion
  pyproject = true;
```
Since you removed `format = "setuptools"`
