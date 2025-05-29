From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sortedl1: init at 1.0.1
Date: Thu, 29 May 2025 19:19:12 +0000
Message-ID: <402148.rc2114600465@nixpkgs.nixlore.dev>
In-Reply-To: <402148.rc2062565736@nixpkgs.nixlore.dev>
References: <402148@nixpkgs.nixlore.dev> <402148.rc2062565736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402148#discussion_r2114600465
X-GitHub-Login: Sigmanificient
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

See: https://github.com/NixOS/nixpkgs/pull/405714
