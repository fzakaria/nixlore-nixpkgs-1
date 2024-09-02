From: "Vinetos" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.python-{watcherclient,zaqarclient,zunclient}: init
Date: Mon, 02 Sep 2024 12:39:30 +0000
Message-ID: <331610.rc1740865446@nixpkgs.nixlore.dev>
In-Reply-To: <331610.rc1740740633@nixpkgs.nixlore.dev>
References: <331610@nixpkgs.nixlore.dev> <331610.rc1740740633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331610#discussion_r1740865446
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-zaqarclient/default.nix b/pkgs/development/python-modules/python-zaqarclient/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "python-zaqarclient";
> +  version = "2.7.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitea {

If I had to choose, I would prefer OpenDev as it is the only official Git repositories plaftorm for OpenStack projects but I'm ok to both or github-only as this is what we have been doing so far.
