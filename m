From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torcheval: init at 0.0.7
Date: Sun, 02 Feb 2025 14:48:05 +0000
Message-ID: <376129.rc1938509066@nixpkgs.nixlore.dev>
In-Reply-To: <376129.r2588570899@nixpkgs.nixlore.dev>
References: <376129@nixpkgs.nixlore.dev> <376129.r2588570899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376129#discussion_r1938509066
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torcheval/torchtnt-nightly.nix b/pkgs/development/python-modules/torcheval/torchtnt-nightly.nix
> @@ -0,0 +1,59 @@
> [...]
> +buildPythonPackage {
> +  inherit pname version;
> +  pyproject = true;
> +
> +  # The GitHub repo has no tag, so we fallback to PyPI instead
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "sha256-eFouZgdVQaqrXIKLY7geLV8GEVPGu6IHKIPK6aLJH8w=";

```suggestion
    hash = "sha256-eFouZgdVQaqrXIKLY7geLV8GEVPGu6IHKIPK6aLJH8w=";
```
