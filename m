From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overturemaps: init at 0.9.0
Date: Fri, 30 Aug 2024 04:12:34 +0000
Message-ID: <338317.rc1737886290@nixpkgs.nixlore.dev>
In-Reply-To: <338317.r2271110126@nixpkgs.nixlore.dev>
References: <338317@nixpkgs.nixlore.dev> <338317.r2271110126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338317#discussion_r1737886290
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/overturemaps/default.nix b/pkgs/tools/misc/overturemaps/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  pkgs,
> +  setuptools,
> +  wheel,
> +}:
> +
> +buildPythonPackage rec {

```suggestion
python3Packages.buildPythonPackage rec {
```
