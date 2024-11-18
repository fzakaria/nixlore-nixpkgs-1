From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colour-science: init at 0.4.6
Date: Mon, 18 Nov 2024 17:50:23 +0000
Message-ID: <280956.rc1847017407@nixpkgs.nixlore.dev>
In-Reply-To: <280956.patch.f57220bf396b@nixpkgs.nixlore.dev>
References: <280956@nixpkgs.nixlore.dev> <280956.patch.f57220bf396b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280956#discussion_r1847017407
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/colour-science/default.nix b/pkgs/development/python-modules/colour-science/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +  python3,
> +  opencolorio,
> +}:
> +buildPythonPackage rec {
> +  pname = "colour-science";
> +  version = "0.4.6";
> +  pyproject = true;
> +  disabled = python3.pkgs.pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.9";
```
