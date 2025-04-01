From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: julia-modules: customisable Python package
Date: Tue, 01 Apr 2025 15:56:32 +0000
Message-ID: <395215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395215
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the `julia.withPackage` hardcoded some python packages to install for specific Julia packages. However, this is not extensible when I need to install certain extra Julia pakcages.

See also https://github.com/NixOS/nixpkgs/blob/fa182a96292a95f966153a237035b8c29f8102a9/pkgs/development/julia-modules/extra-python-packages.nix

Can we possibly allow user to provide their own python package?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/395215
