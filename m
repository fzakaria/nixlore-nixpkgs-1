From: "JuliusFreudenberger" <JuliusFreudenberger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kagiapi: init at 0.2.1-unstable-2025-04-18
Date: Tue, 10 Jun 2025 17:57:33 +0000
Message-ID: <414783.rc2138486301@nixpkgs.nixlore.dev>
In-Reply-To: <414783.rc2134106787@nixpkgs.nixlore.dev>
References: <414783@nixpkgs.nixlore.dev> <414783.rc2134106787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414783#discussion_r2138486301
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/kagiapi/default.nix b/pkgs/development/python-modules/kagiapi/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "kagiapi";
> +  version = "0.2.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Then this is fine. But maybe consider asking upstream if they want to provide proper tags which match the releases on PyPi.
