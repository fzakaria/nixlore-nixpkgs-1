From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanoneigenpy: init at 0.3.0
Date: Fri, 20 Jun 2025 11:22:01 +0000
Message-ID: <395016.rc2158728018@nixpkgs.nixlore.dev>
In-Reply-To: <395016.patch.23a2b7debd51@nixpkgs.nixlore.dev>
References: <395016@nixpkgs.nixlore.dev> <395016.patch.23a2b7debd51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395016#discussion_r2158728018
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanoeigenpy/default.nix b/pkgs/development/python-modules/nanoeigenpy/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    doxygen
> +    nanobind
> +  ];
> +
> +  propagatedBuildInputs = [

```suggestion
  dependencies = [
```
