From: "DutchGerman" <DutchGerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tiptapy: init at 0.20.0
Date: Mon, 10 Mar 2025 16:41:28 +0000
Message-ID: <388727.rc1987661781@nixpkgs.nixlore.dev>
In-Reply-To: <388727.rc1987624951@nixpkgs.nixlore.dev>
References: <388727@nixpkgs.nixlore.dev> <388727.rc1987624951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388727#discussion_r1987661781
X-GitHub-Login: DutchGerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tiptapy/default.nix b/pkgs/development/python-modules/tiptapy/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "tiptapy";
> +  version = "0.20.0";
> +  format = "wheel";
> +
> +  src = fetchPypi {

Going with fetchFromGitHub, since it seems that Pypi (which only supplies the wheel) cannot be tested, `pytestCheckHook` makes that very clear.
