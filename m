From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sortedl1: init at 1.0.1
Date: Thu, 29 May 2025 20:00:00 +0000
Message-ID: <402148.rc2114660312@nixpkgs.nixlore.dev>
In-Reply-To: <402148.rc2062565736@nixpkgs.nixlore.dev>
References: <402148@nixpkgs.nixlore.dev> <402148.rc2062565736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402148#discussion_r2114660312
X-GitHub-Login: jolars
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

Thanks for the clarification, @Sigmanificient !
