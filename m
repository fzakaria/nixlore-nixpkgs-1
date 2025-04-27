From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sortedl1: init at 1.0.1
Date: Sun, 27 Apr 2025 08:45:21 +0000
Message-ID: <402148.rc2062565736@nixpkgs.nixlore.dev>
In-Reply-To: <402148.patch.d6528d90d236@nixpkgs.nixlore.dev>
References: <402148@nixpkgs.nixlore.dev> <402148.patch.d6528d90d236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402148#discussion_r2062565736
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sortedl1/default.nix b/pkgs/development/python-modules/sortedl1/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sortedl1";
> +  version = "1.0.1";
> +  pyproject = true;
> +
> +  src = fetchPypi {

fetchFromGitHub is preferred here unless there is a compelling reason to use Pypi
