From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mapnik: 4.0.5 -> 4.0.7
Date: Sun, 06 Apr 2025 18:19:50 +0000
Message-ID: <394681.c2781543453@nixpkgs.nixlore.dev>
In-Reply-To: <394681@nixpkgs.nixlore.dev>
References: <394681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394681#issuecomment-2781543453
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/usertam/nixpkgs-review-actions/actions/runs/14294527857

I think a test in the python package is consistently failing on both Linux platforms. Good that we checked, but unsure what caused this. 👀
```
python3.12-python-mapnik> =========================== short test summary info ============================
python3.12-python-mapnik> FAILED test/python_tests/cairo_test.py::test_pycairo_svg_surface1 - AssertionError: diff in size (30761) between actual (/tmp/mapnik-cairo-surf...
python3.12-python-mapnik> =========== 1 failed, 351 passed, 8 deselected, 1 warning in 15.56s ============
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist

  :white_check_mark: 6 packages built:

- apacheHttpdPackages.mod_tile
- mapnik
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perl540Packages.Tirex
- perl540Packages.Tirex.devdoc

### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist

  :white_check_mark: 6 packages built:

- apacheHttpdPackages.mod_tile
- mapnik
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perl540Packages.Tirex
- perl540Packages.Tirex.devdoc

### `x86_64-darwin`

  :white_check_mark: 9 packages built:

- mapnik
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perl540Packages.Tirex
- perl540Packages.Tirex.devdoc
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist

### `aarch64-darwin`

  :white_check_mark: 9 packages built:

- mapnik
- perl538Packages.Tirex
- perl538Packages.Tirex.devdoc
- perl540Packages.Tirex
- perl540Packages.Tirex.devdoc
- python312Packages.python-mapnik
- python312Packages.python-mapnik.dist
- python313Packages.python-mapnik
- python313Packages.python-mapnik.dist
