From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.july: init at 0.1.3
Date: Mon, 28 Apr 2025 21:51:52 +0000
Message-ID: <402655.rc2064849512@nixpkgs.nixlore.dev>
In-Reply-To: <402655.patch.21b2bad2abcd@nixpkgs.nixlore.dev>
References: <402655@nixpkgs.nixlore.dev> <402655.patch.21b2bad2abcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402655#discussion_r2064849512
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/july/default.nix b/pkgs/development/python-modules/july/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "july";
> +  version = "0.1.3";
> +  pyproject = true;
> +
> +  src = fetchPypi {

```suggestion
  # No tags on GitHub
  src = fetchPypi {
```
