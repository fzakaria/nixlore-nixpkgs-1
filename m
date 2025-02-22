From: "xyven1" <xyven1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dronecan-gui-tool: init at 1.2.28-unstable-2025-06-17
Date: Sat, 22 Feb 2025 00:12:08 +0000
Message-ID: <310975.rc1966340090@nixpkgs.nixlore.dev>
In-Reply-To: <310975.rc1966278355@nixpkgs.nixlore.dev>
References: <310975@nixpkgs.nixlore.dev> <310975.rc1966278355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310975#discussion_r1966340090
X-GitHub-Login: xyven1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/qtwidgets/default.nix b/pkgs/development/python-modules/qtwidgets/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildPythonPackage,
> +  fetchFromGitHub,
> +  pyqt5,
> +  setuptools-scm,
> +}:
> +buildPythonPackage {
> +  pname = "qtwidgets";
> +  version = "1.2";

Done.
