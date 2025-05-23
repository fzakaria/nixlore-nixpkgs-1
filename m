From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python3Packages.snappy: init at 3.2
Date: Fri, 23 May 2025 15:58:11 +0000
Message-ID: <409968.rc2104897498@nixpkgs.nixlore.dev>
In-Reply-To: <409968.rc2104420836@nixpkgs.nixlore.dev>
References: <409968@nixpkgs.nixlore.dev> <409968.rc2104420836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409968#discussion_r2104897498
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tkinter-gl/default.nix b/pkgs/development/python-modules/tkinter-gl/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "tkinter-gl";
> +  version = "1.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.11";
> +
> +  src = fetchPypi {

> `fetchFromGitHub` is preferred

`tkinter-gl` has no releases or tags on github. What should I do in this case?
