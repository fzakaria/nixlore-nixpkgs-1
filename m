From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.testbook: fix build
Date: Sat, 10 Feb 2024 20:37:48 +0000
Message-ID: <287859.rc1485261485@nixpkgs.nixlore.dev>
In-Reply-To: <287859.patch.33cb7d53874d@nixpkgs.nixlore.dev>
References: <287859@nixpkgs.nixlore.dev> <287859.patch.33cb7d53874d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287859#discussion_r1485261485
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testbook/default.nix b/pkgs/development/python-modules/testbook/default.nix
> @@ -27,6 +28,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      nbclient
>      nbformat
> +    setuptools

Build time dependencies go into `nativeBuildInputs`.
