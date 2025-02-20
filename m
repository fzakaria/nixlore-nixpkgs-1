From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.color-manager: init at 0-unstable-2024-11-15
Date: Thu, 20 Feb 2025 15:59:30 +0000
Message-ID: <368041.rc1963861474@nixpkgs.nixlore.dev>
In-Reply-To: <368041.patch.17101ad0914d@nixpkgs.nixlore.dev>
References: <368041@nixpkgs.nixlore.dev> <368041.patch.17101ad0914d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368041#discussion_r1963861474
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/color-manager/default.nix b/pkgs/development/python-modules/color-manager/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "NicklasVraa";
> +    repo = "Color-manager";
> +    rev = "9e55e0971ecd0e3141ed5d7d9a8377f7052cef96";
> +    hash = "sha256-kXRjp1sFgSiIQC9+fUQcNRK990Hd5nZwJpRGB7qRYrY=";
> +  };
> +
> +  propagatedBuildInputs = [

```suggestion
  build-system = [ setuptools ];

  dependencies = [
```
