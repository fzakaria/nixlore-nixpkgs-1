From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Canonical way to build a Python package that uses Bazel?
Date: Sat, 30 Nov 2024 07:36:35 +0000
Message-ID: <360331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360331
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I couldn't find a canonical way to build a Python package using Bazel.

I did find this package, which does it by calling out to `buildBazelPackage`, then giving the wheel it produces to `buildPythonPackage`: https://github.com/NixOS/nixpkgs/blob/57feb2a16f705eeffb075888d92a986e66473012/pkgs/development/python-modules/tensorflow-probability/default.nix

Is this the best way?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360331
