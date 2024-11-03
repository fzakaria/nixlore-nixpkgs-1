From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arouteserver: init at 1.23.1
Date: Sun, 03 Nov 2024 15:58:28 +0000
Message-ID: <353218.rc1827012679@nixpkgs.nixlore.dev>
In-Reply-To: <353218.patch.89ab9552e246@nixpkgs.nixlore.dev>
References: <353218@nixpkgs.nixlore.dev> <353218.patch.89ab9552e246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353218#discussion_r1827012679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arouteserver/package.nix b/pkgs/by-name/ar/arouteserver/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +  fetchFromGitHub,
> +  bgpq4,
> +}:
> +
> +python3Packages.buildPythonPackage rec {
> +  pname = "arouteserver";
> +  version = "1.23.1";
> +  format = "pyproject";

```suggestion
  pyproject = true;
```
