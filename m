From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.python-{watcherclient,zaqarclient,zunclient}: init
Date: Mon, 02 Sep 2024 11:14:37 +0000
Message-ID: <331610.rc1740740633@nixpkgs.nixlore.dev>
In-Reply-To: <331610.patch.c4ff89b0002b@nixpkgs.nixlore.dev>
References: <331610@nixpkgs.nixlore.dev> <331610.patch.c4ff89b0002b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331610#discussion_r1740740633
X-GitHub-Login: SuperSandro2000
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

I think we so far preferred fetching from github https://github.com/openstack/python-zaqarclient
