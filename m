From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.python-{watcherclient,zaqarclient,zunclient}: init
Date: Mon, 02 Sep 2024 16:40:55 +0000
Message-ID: <331610.rc1741122905@nixpkgs.nixlore.dev>
In-Reply-To: <331610.rc1740743346@nixpkgs.nixlore.dev>
References: <331610@nixpkgs.nixlore.dev> <331610.rc1740743346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331610#discussion_r1741122905
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-watcherclient/default.nix b/pkgs/development/python-modules/python-watcherclient/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "python-watcherclient";
> +  version = "4.4.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.8";
> +
> +  src = fetchFromGitea {

Thank you for the review. I've handled all your feedbacks :)
