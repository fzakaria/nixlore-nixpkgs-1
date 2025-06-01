From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mayavi: 4.8.2 -> 4.8.3
Date: Sun, 01 Jun 2025 15:33:34 +0000
Message-ID: <410843.c2927427487@nixpkgs.nixlore.dev>
In-Reply-To: <410843@nixpkgs.nixlore.dev>
References: <410843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410843#issuecomment-2927427487
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 410843`
Commit: `d3090fbc1ef6682adcba7d373ef9fea8cee68da9`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.mayavi
- python313Packages.mayavi.dist

  :white_check_mark: 2 packages built:

- python312Packages.mayavi
- python312Packages.mayavi.dist

---

Error logs: `x86_64-linux`

python313Packages.mayavi
<pre>Executing setuptoolsBuildPhase
setup.py build flags: ''
/nix/store/02ryc7nglxfpzv84db8hrw2igh7v2vav-python3.13-setuptools-78.1.0/lib/python3.13/site-packages/setuptools/dist.py:759: SetuptoolsDeprecationWarning: License classifiers are deprecated.
!!

        ********************************************************************************
        Please consider removing the following classifiers in favor of a SPDX license expression:

        License :: OSI Approved :: BSD License

        See https://packaging.python.org/en/latest/guides/writing-pyproject-toml/#license for details.
        ********************************************************************************

!!
  self._finalize_license_expression()
running bdist_wheel
running build
running build_py
Building tvtk_classes.zip
/nix/store/52b8nyvqpzgvbx8v7mhkpz3ny1h7amil-setuptools-build-hook/nix-support/setup-hook: line 6:    59 Segmentation fault      /nix/store/2mab9iiwhcqwk75qwvp3zv0bvbiaq6cs-python3-3.13.3/bin/python3.13 nix_run_setup "${flagsArray[@]}" bdist_wheel</pre>
