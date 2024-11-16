From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Sat, 16 Nov 2024 15:43:37 +0000
Message-ID: <354823.rc1845002976@nixpkgs.nixlore.dev>
In-Reply-To: <354823.patch.bfec9ac86589@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev> <354823.patch.bfec9ac86589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#discussion_r1845002976
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/papis/default.nix b/pkgs/development/python-modules/papis/default.nix
> @@ -24,28 +28,32 @@
> [...]
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-iRrf37hq+9D01JRaQIqg7yTPbLX6I0ZGnzG3r1DX464=";
> +    hash = "sha256-UpZoMYk4URN8tSFGIynVzWMk+9S0izROAgbx6uI2cN8=";
>    };
>  
> +  build-system = [ hatchling ];
> +
>    propagatedBuildInputs = [

```suggestion
  dependencies = [
```
