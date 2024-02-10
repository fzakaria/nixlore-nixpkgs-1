From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.testbook: fix build
Date: Sat, 10 Feb 2024 20:43:06 +0000
Message-ID: <287859.rc1485266414@nixpkgs.nixlore.dev>
In-Reply-To: <287859.rc1485261485@nixpkgs.nixlore.dev>
References: <287859@nixpkgs.nixlore.dev> <287859.rc1485261485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287859#discussion_r1485266414
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testbook/default.nix b/pkgs/development/python-modules/testbook/default.nix
> @@ -27,6 +28,7 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      nbclient
>      nbformat
> +    setuptools

Done.
