From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python312Packages.svgdigitizer: init at 0.12.6
Date: Wed, 09 Jul 2025 14:43:53 +0000
Message-ID: <423464.c3052937371@nixpkgs.nixlore.dev>
In-Reply-To: <423464@nixpkgs.nixlore.dev>
References: <423464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423464#issuecomment-3052937371
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423464`
Commit: `100160735dd731bc561b2d91368c5d42ddbf85e1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pybibget
- pybibget.dist

  :white_check_mark: 42 packages built:

- python312Packages.jupyter-book
- python312Packages.jupyter-book.dist
- python312Packages.pybtex
- python312Packages.pybtex-docutils
- python312Packages.pybtex-docutils.dist
- python312Packages.pybtex.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sphinx-hoverxref
- python312Packages.sphinx-hoverxref.dist
- python312Packages.sphinx-hoverxref.doc
- python312Packages.sphinx-jupyterbook-latex
- python312Packages.sphinx-jupyterbook-latex.dist
- python312Packages.sphinxcontrib-bibtex
- python312Packages.sphinxcontrib-bibtex.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python312Packages.svgpathtools
- python312Packages.svgpathtools.dist
- python313Packages.jupyter-book
- python313Packages.jupyter-book.dist
- python313Packages.pybtex
- python313Packages.pybtex-docutils
- python313Packages.pybtex-docutils.dist
- python313Packages.pybtex.dist
- python313Packages.sphinx-hoverxref
- python313Packages.sphinx-hoverxref.dist
- python313Packages.sphinx-hoverxref.doc
- python313Packages.sphinx-jupyterbook-latex
- python313Packages.sphinx-jupyterbook-latex.dist
- python313Packages.sphinxcontrib-bibtex
- python313Packages.sphinxcontrib-bibtex.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist
- python313Packages.svgpathtools
- python313Packages.svgpathtools.dist
- strictdoc
- strictdoc.dist
- termpdfpy
- termpdfpy.dist

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- pybibget
- pybibget.dist
- python312Packages.pymatgen
- python312Packages.pymatgen.dist
- python312Packages.sumo
- python312Packages.sumo.dist
- python312Packages.svgdigitizer
- python312Packages.svgdigitizer.dist
- python313Packages.svgdigitizer
- python313Packages.svgdigitizer.dist

  :white_check_mark: 32 packages built:

- python312Packages.jupyter-book
- python312Packages.jupyter-book.dist
- python312Packages.pybtex
- python312Packages.pybtex-docutils
- python312Packages.pybtex-docutils.dist
- python312Packages.pybtex.dist
- python312Packages.sphinx-hoverxref
- python312Packages.sphinx-hoverxref.dist
- python312Packages.sphinx-hoverxref.doc
- python312Packages.sphinx-jupyterbook-latex
- python312Packages.sphinx-jupyterbook-latex.dist
- python312Packages.sphinxcontrib-bibtex
- python312Packages.sphinxcontrib-bibtex.dist
- python312Packages.svgpathtools
- python312Packages.svgpathtools.dist
- python313Packages.jupyter-book
- python313Packages.jupyter-book.dist
- python313Packages.pybtex
- python313Packages.pybtex-docutils
- python313Packages.pybtex-docutils.dist
- python313Packages.pybtex.dist
- python313Packages.sphinx-hoverxref
- python313Packages.sphinx-hoverxref.dist
- python313Packages.sphinx-hoverxref.doc
- python313Packages.sphinx-jupyterbook-latex
- python313Packages.sphinx-jupyterbook-latex.dist
- python313Packages.sphinxcontrib-bibtex
- python313Packages.sphinxcontrib-bibtex.dist
- python313Packages.svgpathtools
- python313Packages.svgpathtools.dist
- termpdfpy
- termpdfpy.dist

---

Error logs: `x86_64-linux`

pybibget
<pre>source root is pybibget-0.1.0
setting SOURCE_DATE_EPOCH to timestamp 1673353836 of file "pybibget-0.1.0/setup.cfg"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/hv8xyk68b48ybj912m3a3kz904s0djas-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
    ...<4 lines>...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'

ERROR Backend 'setuptools.build_meta' is not available.</pre>

---

Error logs: `aarch64-darwin`

pybibget
<pre>source root is pybibget-0.1.0
setting SOURCE_DATE_EPOCH to timestamp 1673353836 of file "pybibget-0.1.0/setup.cfg"
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File "/nix/store/dms3bgya5yjgs7xy30c1yxbvg4fnikfb-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
    ...<4 lines>...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import 'setuptools.build_meta'

ERROR Backend 'setuptools.build_meta' is not available.</pre>

python312Packages.pymatgen
<pre>SKIPPED [1] tests/transformations/test_advanced_transformations.py:334: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:342: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:352: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:364: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:492: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:540: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:549: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:607: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:617: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:638: mcsqs not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:656: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:670: icet not installed.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:681: icet not installed.
SKIPPED [1] tests/transformations/test_standard_transformations.py:239: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:256: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:274: enum_lib not present.
SKIPPED [1] tests/transformations/test_standard_transformations.py:280: enum_lib not present.
SKIPPED [1] tests/transformations/test_advanced_transformations.py:874: hiphive not present
SKIPPED [1] tests/transformations/test_site_transformations.py:213: enum_lib not present.
1 failed, 2698 passed, 183 skipped, 416566 warnings in 783.16s (0:13:03)</pre>

python312Packages.svgdigitizer
<pre>svgdigitizer/entrypoint.py::svgdigitizer.entrypoint.__test__.paginate
svgdigitizer/entrypoint.py::svgdigitizer.entrypoint.__test__.paginate
  <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

svgdigitizer/entrypoint.py::svgdigitizer.entrypoint.__test__.paginate
svgdigitizer/entrypoint.py::svgdigitizer.entrypoint.__test__.paginate
  <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

svgdigitizer/entrypoint.py::svgdigitizer.entrypoint.__test__.paginate
  <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type swigvarlink has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED svgdigitizer/electrochemistry/cv.py::svgdigitizer.electrochemistry.cv.CV
FAILED svgdigitizer/electrochemistry/cv.py::svgdigitizer.electrochemistry.cv.CV.plot
FAILED svgdigitizer/entrypoint.py::svgdigitizer.entrypoint.__test__.plot
FAILED svgdigitizer/svgfigure.py::svgdigitizer.svgfigure.SVGFigure.plot
FAILED svgdigitizer/svgplot.py::svgdigitizer.svgplot.SVGPlot.plot
================== 5 failed, 72 passed, 5 warnings in 12.43s ===================
sys:1: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python313Packages.svgdigitizer
<pre>svgdigitizer/entrypoint.py::svgdigitizer.entrypoint.__test__.paginate
svgdigitizer/entrypoint.py::svgdigitizer.entrypoint.__test__.paginate
  <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type SwigPyPacked has no __module__ attribute

svgdigitizer/entrypoint.py::svgdigitizer.entrypoint.__test__.paginate
svgdigitizer/entrypoint.py::svgdigitizer.entrypoint.__test__.paginate
  <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type SwigPyObject has no __module__ attribute

svgdigitizer/entrypoint.py::svgdigitizer.entrypoint.__test__.paginate
  <frozen importlib._bootstrap>:488: DeprecationWarning: builtin type swigvarlink has no __module__ attribute

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED svgdigitizer/electrochemistry/cv.py::svgdigitizer.electrochemistry.cv.CV
FAILED svgdigitizer/electrochemistry/cv.py::svgdigitizer.electrochemistry.cv.CV.plot
FAILED svgdigitizer/entrypoint.py::svgdigitizer.entrypoint.__test__.plot
FAILED svgdigitizer/svgfigure.py::svgdigitizer.svgfigure.SVGFigure.plot
FAILED svgdigitizer/svgplot.py::svgdigitizer.svgplot.SVGPlot.plot
================== 5 failed, 72 passed, 5 warnings in 53.18s ===================
<sys>:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>
