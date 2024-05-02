From: "CorbanR" <CorbanR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pikepdf
Date: Thu, 02 May 2024 16:28:21 +0000
Message-ID: <306651.c2090977605@nixpkgs.nixlore.dev>
In-Reply-To: <306651@nixpkgs.nixlore.dev>
References: <306651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306651#issuecomment-2090977605
X-GitHub-Login: CorbanR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to use `nix-build -E 'with import <nixpkgs> { }; callPackage ./default.nix {attrs=pkgs.attrs; buildPythonPackage=pkgs.buildPythonPackage; deprecated=pkgs.deprecated; hypothesis=pkgs.hypothesis; lxml=pkgs.lxml; mupdf-headless=pkgs.mupdf-headless; numpy=pkgs.numpy; packaging=pkgs.packaging; pillow=pkgs.pillow; psutil=pkgs.psutil; pybind11=pkgs.pybind11; pytest-xdist=pkgs.pytest-xdist; pytestCheckHook=pkgs.pytestCheckHook; python-dateutil=pkgs.python.dateutil; python-xmp-toolkit=pkgs.python-xmp-toolkit; pythonOlder=pkgs.pythonOlder; setuptools=pkgs.setuptools;}'` to build the `default.nix` but am having issues with `pkgs.buildPythonPackage` anyone have any suggestions on how I can build this locally? I want to try and upgrade the package and `path.patch`.
