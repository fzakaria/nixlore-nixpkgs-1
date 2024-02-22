From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.airium: init at 0.2.6
Date: Thu, 22 Feb 2024 20:18:15 +0000
Message-ID: <285101.rc1499889754@nixpkgs.nixlore.dev>
In-Reply-To: <285101.patch.2a2b7fb89f3b@nixpkgs.nixlore.dev>
References: <285101@nixpkgs.nixlore.dev> <285101.patch.2a2b7fb89f3b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285101#discussion_r1499889754
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/airium/default.nix b/pkgs/development/python-modules/airium/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +, pytestCheckHook
> +, beautifulsoup4
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "airium";
> +  version = "0.2.6";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```
