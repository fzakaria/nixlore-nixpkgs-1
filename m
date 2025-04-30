From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fireworks-ai: init at 0.15.12
Date: Wed, 30 Apr 2025 16:46:10 +0000
Message-ID: <402688.rc2069088788@nixpkgs.nixlore.dev>
In-Reply-To: <402688.patch.048ae19dfee1@nixpkgs.nixlore.dev>
References: <402688@nixpkgs.nixlore.dev> <402688.patch.048ae19dfee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402688#discussion_r2069088788
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fireworks-ai/default.nix b/pkgs/development/python-modules/fireworks-ai/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "fireworks-ai";
> +  version = "0.15.12";
> +  pyproject = true;
> +
> +  src = fetchPypi {

```suggestion

  # No GitHub available
  src = fetchPypi {
```
