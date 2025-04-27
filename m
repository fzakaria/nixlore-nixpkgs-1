From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.download: init at 0.3.5
Date: Sun, 27 Apr 2025 17:32:53 +0000
Message-ID: <402140.rc2062684191@nixpkgs.nixlore.dev>
In-Reply-To: <402140.rc2062565930@nixpkgs.nixlore.dev>
References: <402140@nixpkgs.nixlore.dev> <402140.rc2062565930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402140#discussion_r2062684191
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/download/default.nix b/pkgs/development/python-modules/download/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "download";
> +  version = "0.3.5";
> +  pyproject = true;
> +
> +  src = fetchPypi {

Like I wrote for another PR, I am not sure where this recommendation is coming from? I haven't been able to find it in the docs (which provide several examples using `fetchPypi`). There are also 6k+ packages using `fetchPypi` in nixpkgs right now.
