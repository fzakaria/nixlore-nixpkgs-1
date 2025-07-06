From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.pyyaml-env-tag: 0.1 -> 1.1
Date: Sun, 06 Jul 2025 08:54:44 +0000
Message-ID: <407711.c3041220283@nixpkgs.nixlore.dev>
In-Reply-To: <407711@nixpkgs.nixlore.dev>
References: <407711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407711#issuecomment-3041220283
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407711`
Commit: `e6dbd46c330650f748ac96cabe22cc7a850e38db`

---
### `x86_64-linux`

  :fast_forward: 13 packages marked as broken and skipped:

- cura
- netbox_4_1
- netbox_4_2
- python312Packages.netbox-attachments
- python312Packages.netbox-attachments.dist
- python312Packages.netbox-contract
- python312Packages.netbox-contract.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist

  :x: 78 packages failed to build:

- bambu-studio
- bambu-studio.debug
- cantor (libsForQt5.cantor, plasma5Packages.cantor)
- dartsim
- haskellPackages.hmatrix-nlopt
- haskellPackages.hmatrix-nlopt.doc
- haskellPackages.srtree
- haskellPackages.srtree.doc
- hydrus
- hydrus.doc
- jasp-desktop
- labplot
- mike (python313Packages.mike)
- mike.dist (python313Packages.mike.dist)
- netbox
- ntfy-sh
- openturns
- orca-slicer
- orca-slicer.debug
- prusa-slicer
- prusa-slicer.debug
- python312Packages.dartsim
- python312Packages.mike
- python312Packages.mike.dist
- python312Packages.mkdocs-jupyter
- python312Packages.mkdocs-jupyter.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.openturns
- python312Packages.pygmo
- python312Packages.pynest2d
- python312Packages.rpy2
- python312Packages.rpy2.dist
- python313Packages.dartsim
- python313Packages.mkdocs-jupyter
- python313Packages.mkdocs-jupyter.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- python313Packages.openturns
- python313Packages.pygmo
- python313Packages.pynest2d
- python313Packages.rpy2
- python313Packages.rpy2.dist
- resorter
- sage
- sageWithDoc
- shogun
- shogun.dev
- shogun.doc
- stellarium
- super-slicer (super-slicer-latest)
- super-slicer-beta
- super-slicer-beta.debug
- super-slicer.debug (super-slicer-latest.debug)

  :white_check_mark: 126 packages built:

- codechecker
- codechecker.dist
- copier
- copier.dist
- griffe (python313Packages.griffe)
- griffe.dist (python313Packages.griffe.dist)
- haskellPackages.nlopt-haskell
- haskellPackages.nlopt-haskell.doc
- libnest2d
- mkdocs (python313Packages.mkdocs)
- mkdocs.dist (python313Packages.mkdocs.dist)
- nlopt
- nlopt.doc
- pagmo2
- prefect
- prefect.dist
- python312Packages.banks
- python312Packages.banks.dist
- python312Packages.canals
- python312Packages.canals.dist
- python312Packages.griffe
- python312Packages.griffe.dist
- python312Packages.mkdocs
- python312Packages.mkdocs-autolinks-plugin
- python312Packages.mkdocs-autolinks-plugin.dist
- python312Packages.mkdocs-autorefs
- python312Packages.mkdocs-autorefs.dist
- python312Packages.mkdocs-awesome-nav
- python312Packages.mkdocs-awesome-nav.dist
- python312Packages.mkdocs-drawio-exporter
- python312Packages.mkdocs-drawio-exporter.dist
- python312Packages.mkdocs-drawio-file
- python312Packages.mkdocs-drawio-file.dist
- python312Packages.mkdocs-exclude
- python312Packages.mkdocs-exclude.dist
- python312Packages.mkdocs-git-authors-plugin
- python312Packages.mkdocs-git-authors-plugin.dist
- python312Packages.mkdocs-git-committers-plugin-2
- python312Packages.mkdocs-git-committers-plugin-2.dist
- python312Packages.mkdocs-git-revision-date-localized-plugin
- python312Packages.mkdocs-git-revision-date-localized-plugin.dist
- python312Packages.mkdocs-gitlab
- python312Packages.mkdocs-gitlab.dist
- python312Packages.mkdocs-glightbox
- python312Packages.mkdocs-glightbox.dist
- python312Packages.mkdocs-macros
- python312Packages.mkdocs-macros.dist
- python312Packages.mkdocs-markmap
- python312Packages.mkdocs-markmap.dist
- python312Packages.mkdocs-material
- python312Packages.mkdocs-material.dist
- python312Packages.mkdocs-mermaid2-plugin
- python312Packages.mkdocs-mermaid2-plugin.dist
- python312Packages.mkdocs-minify-plugin
- python312Packages.mkdocs-minify-plugin.dist
- python312Packages.mkdocs-redirects
- python312Packages.mkdocs-redirects.dist
- python312Packages.mkdocs-redoc-tag
- python312Packages.mkdocs-redoc-tag.dist
- python312Packages.mkdocs-rss-plugin
- python312Packages.mkdocs-rss-plugin.dist
- python312Packages.mkdocs-swagger-ui-tag
- python312Packages.mkdocs-swagger-ui-tag.dist
- python312Packages.mkdocs.dist
- python312Packages.mkdocstrings
- python312Packages.mkdocstrings-python
- python312Packages.mkdocstrings-python.dist
- python312Packages.mkdocstrings.dist
- python312Packages.neoteroi-mkdocs
- python312Packages.neoteroi-mkdocs.dist
- python312Packages.nlopt (python313Packages.nlopt)
- python312Packages.nlopt.doc (python313Packages.nlopt.doc)
- python312Packages.pyyaml-env-tag
- python312Packages.pyyaml-env-tag.dist
- python313Packages.banks
- python313Packages.banks.dist
- python313Packages.canals
- python313Packages.canals.dist
- python313Packages.mkdocs-autolinks-plugin
- python313Packages.mkdocs-autolinks-plugin.dist
- python313Packages.mkdocs-autorefs
- python313Packages.mkdocs-autorefs.dist
- python313Packages.mkdocs-awesome-nav
- python313Packages.mkdocs-awesome-nav.dist
- python313Packages.mkdocs-drawio-exporter
- python313Packages.mkdocs-drawio-exporter.dist
- python313Packages.mkdocs-drawio-file
- python313Packages.mkdocs-drawio-file.dist
- python313Packages.mkdocs-exclude
- python313Packages.mkdocs-exclude.dist
- python313Packages.mkdocs-git-authors-plugin
- python313Packages.mkdocs-git-authors-plugin.dist
- python313Packages.mkdocs-git-committers-plugin-2
- python313Packages.mkdocs-git-committers-plugin-2.dist
- python313Packages.mkdocs-git-revision-date-localized-plugin
- python313Packages.mkdocs-git-revision-date-localized-plugin.dist
- python313Packages.mkdocs-gitlab
- python313Packages.mkdocs-gitlab.dist
- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.mkdocs-macros
- python313Packages.mkdocs-macros.dist
- python313Packages.mkdocs-markmap
- python313Packages.mkdocs-markmap.dist
- python313Packages.mkdocs-material
- python313Packages.mkdocs-material.dist
- python313Packages.mkdocs-mermaid2-plugin
- python313Packages.mkdocs-mermaid2-plugin.dist
- python313Packages.mkdocs-minify-plugin
- python313Packages.mkdocs-minify-plugin.dist
- python313Packages.mkdocs-redirects
- python313Packages.mkdocs-redirects.dist
- python313Packages.mkdocs-redoc-tag
- python313Packages.mkdocs-redoc-tag.dist
- python313Packages.mkdocs-rss-plugin
- python313Packages.mkdocs-rss-plugin.dist
- python313Packages.mkdocs-swagger-ui-tag
- python313Packages.mkdocs-swagger-ui-tag.dist
- python313Packages.mkdocstrings
- python313Packages.mkdocstrings-python
- python313Packages.mkdocstrings-python.dist
- python313Packages.mkdocstrings.dist
- python313Packages.neoteroi-mkdocs
- python313Packages.neoteroi-mkdocs.dist
- python313Packages.pyyaml-env-tag
- python313Packages.pyyaml-env-tag.dist

---

Error logs: `x86_64-linux`

haskellPackages.srtree
<pre>    In an equation for ‘getBranches’:
        Patterns of type ‘Fix (TupleF a)’ not matched:
            Fix (Single _)
            Fix (T _ _)
    |
234 |       getBranches (Fix (Branch x y z)) = (y,z)
    |       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

src/Algorithm/SRTree/AD.hs:331:11: warning: [GHC-62161] [-Wincomplete-patterns]
    Pattern match(es) are non-exhaustive
    In an equation for ‘makeFwd’:
        Patterns of type ‘(IntMap.Key, (a, Int, Int, Double))’ not matched:
            (_, (p, _, _, _)) where p is not one of {2, 0, 1}
            (_, (0, p, _, _)) where p is not one of {2, 0, 1}
    |
331 |           makeFwd (j, (0, 0, ix, _)) = do let j' = j2ix IntMap.! j
    |           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^...
[15 of 26] Compiling Algorithm.SRTree.Likelihoods ( src/Algorithm/SRTree/Likelihoods.hs, dist/build/Algorithm/SRTree/Likelihoods.p_o )
[16 of 26] Compiling Algorithm.SRTree.ModelSelection ( src/Algorithm/SRTree/ModelSelection.hs, dist/build/Algorithm/SRTree/ModelSelection.p_o )
/nix/store/nlqc1vm5psq2jjr5df6z25gkxkfqbvxx-stdenv-linux/setup: line 1763:   308 Killed                  ./Setup build</pre>

hydrus
<pre>test_client_api (hydrus.test.TestClientAPI.TestClientAPI.test_client_api) ... ERROR

======================================================================
ERROR: test_client_api (hydrus.test.TestClientAPI.TestClientAPI.test_client_api)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/1hal237dn49ba6j9zqnjipz30d6pms3b-hydrus-627/lib/python3.13/site-packages/hydrus/test/TestClientAPI.py", line 7689, in test_client_api
    self._test_add_files_migrate_files( connection, set_up_permissions )
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/1hal237dn49ba6j9zqnjipz30d6pms3b-hydrus-627/lib/python3.13/site-packages/hydrus/test/TestClientAPI.py", line 1214, in _test_add_files_migrate_files
    [ ( ( content_update_package, ), kwargs ) ] = TG.test_controller.GetWrite( 'content_updates' )
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ValueError: not enough values to unpack (expected 1, got 0)

----------------------------------------------------------------------
Ran 1 test in 2.131s

FAILED (errors=1)
This was version 627
Fontconfig error: Cannot load default config file: No such file: (null)</pre>

mike
<pre>@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mike
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.4, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/source
collecting ...
collected 436 items

test/integration/test_alias.py ...................                       [  4%]
test/integration/test_command_line.py .....                              [  5%]
test/integration/test_delete.py </pre>

prusa-slicer
<pre>[ 14%] Linking CXX static library libadmesh.a
[ 14%] Built target admesh
[ 14%] Building CXX object src/libslic3r/CMakeFiles/libslic3r_cgal.dir/Geometry/VoronoiUtilsCgal.cpp.o
[ 14%] Building CXX object src/libslic3r/CMakeFiles/libslic3r_cgal.dir/IntersectionPoints.cpp.o
[ 14%] Building CXX object src/libslic3r/CMakeFiles/libslic3r_cgal.dir/CutSurface.cpp.o
[ 14%] Building CXX object src/libslic3r/CMakeFiles/libslic3r_cgal.dir/SLA/SupportIslands/VoronoiDiagramCGAL.cpp.o
[ 15%] Building CXX object src/libslic3r/CMakeFiles/libslic3r_cgal.dir/MeshBoolean.cpp.o
[ 15%] Building CXX object src/libslic3r/CMakeFiles/libslic3r_cgal.dir/TryCatchSignal.cpp.o
[ 15%] Building CXX object src/libslic3r/CMakeFiles/libslic3r_cgal.dir/Triangulation.cpp.o
[ 16%] Linking CXX static library libclipper.a
[ 16%] Built target clipper
[ 16%] Linking CXX static library libimgui.a
[ 16%] Built target imgui
/nix/store/3awwcrqv9lpcq553zs2zb7y0mr5niswd-clang-wrapper-19.1.7/bin/clang++: line 268:  2638 Killed                  /nix/store/v5gysnyx66ap7kzf9mhas1wv5hrh2dmv-clang-19.1.7/bin/clang++ "@$responseFile"
make[2]: *** [src/libslic3r/CMakeFiles/libslic3r_cgal.dir/build.make:121: src/libslic3r/CMakeFiles/libslic3r_cgal.dir/MeshBoolean.cpp.o] Error 137
make[2]: *** Waiting for unfinished jobs....
/nix/store/3awwcrqv9lpcq553zs2zb7y0mr5niswd-clang-wrapper-19.1.7/bin/clang++: line 268:  2634 Killed                  /nix/store/v5gysnyx66ap7kzf9mhas1wv5hrh2dmv-clang-19.1.7/bin/clang++ "@$responseFile"
make[2]: *** [src/libslic3r/CMakeFiles/libslic3r_cgal.dir/build.make:79: src/libslic3r/CMakeFiles/libslic3r_cgal.dir/CutSurface.cpp.o] Error 137
make[1]: *** [CMakeFiles/Makefile2:1572: src/libslic3r/CMakeFiles/libslic3r_cgal.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

python312Packages.mike
<pre>@nix { "action": "setPhase", "phase": "pythonCatchConflictsPhase" }
Running phase: pythonRemoveBinBytecodePhase
@nix { "action": "setPhase", "phase": "pythonRemoveBinBytecodePhase" }
Running phase: pythonImportsCheckPhase
@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mike
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.3.5, pluggy-1.6.0
rootdir: /build/source
collecting ...
collected 436 items

test/integration/test_alias.py ...................                       [  4%]
test/integration/test_command_line.py .....                              [  5%]
test/integration/test_delete.py .</pre>

python312Packages.mkdocs-jupyter
<pre>@nix { "action": "setPhase", "phase": "pythonImportsCheckPhase" }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mkdocs_jupyter
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.3.5, pluggy-1.6.0 -- /nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/bin/python3.12
cachedir: .pytest_cache
rootdir: /build/mkdocs_jupyter-0.25.1
configfile: pyproject.toml
plugins: cov-nixpkgs-stub-1.0.0
collecting ...
collecting 11 items
collecting 18 items
collected 18 items

src/mkdocs_jupyter/tests/test_base_usage.py::test_notebook_renders[base-with-nbs-pys.yml] PASSED
src/mkdocs_jupyter/tests/test_base_usage.py::test_notebook_renders[base-with-nbs.yml] </pre>

python312Packages.pygmo
<pre>[  9%] Building CXX object pygmo/CMakeFiles/core.dir/expose_bfes.cpp.o
[ 13%] Building CXX object pygmo/CMakeFiles/core.dir/expose_algorithms_0.cpp.o
[ 18%] Building CXX object pygmo/CMakeFiles/core.dir/common_base.cpp.o
[ 22%] Building CXX object pygmo/CMakeFiles/core.dir/expose_algorithms_1.cpp.o
[ 27%] Building CXX object pygmo/CMakeFiles/core.dir/bfe.cpp.o
[ 31%] Building CXX object pygmo/CMakeFiles/core.dir/common_utils.cpp.o
[ 36%] Building CXX object pygmo/CMakeFiles/core.dir/core.cpp.o
[ 40%] Building CXX object pygmo/CMakeFiles/core.dir/island.cpp.o
[ 45%] Building CXX object pygmo/CMakeFiles/core.dir/topology.cpp.o
[ 50%] Building CXX object pygmo/CMakeFiles/core.dir/s_policy.cpp.o
[ 54%] Building CXX object pygmo/CMakeFiles/core.dir/expose_topologies.cpp.o
[ 59%] Building CXX object pygmo/CMakeFiles/core.dir/expose_problems_0.cpp.o
[ 63%] Building CXX object pygmo/CMakeFiles/core.dir/problem.cpp.o
[ 72%] Building CXX object pygmo/CMakeFiles/core.dir/expose_islands.cpp.o
[ 72%] Building CXX object pygmo/CMakeFiles/core.dir/docstrings.cpp.o
[ 77%] Building CXX object pygmo/CMakeFiles/core.dir/algorithm.cpp.o
[ 81%] Building CXX object pygmo/CMakeFiles/core.dir/expose_r_policies.cpp.o
[ 86%] Building CXX object pygmo/CMakeFiles/core.dir/handle_thread_py_exception.cpp.o
[ 90%] Building CXX object pygmo/CMakeFiles/core.dir/r_policy.cpp.o
[ 95%] Building CXX object pygmo/CMakeFiles/core.dir/expose_s_policies.cpp.o</pre>

python312Packages.pynest2d
<pre>CMake Warning (dev) at cmake/FindSIP.cmake:27 (find_package):
  Policy CMP0148 is not set: The FindPythonInterp and FindPythonLibs modules
  are removed.  Run "cmake --help-policy CMP0148" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonLibs: /nix/store/89laaz8x9pdydxzz74p0vd8vdj0szqbq-python3-3.12.11/lib/libpython3.12.so (found suitable version "3.12.11", minimum required is "3.5")
Traceback (most recent call last):
  File "<string>", line 1, in <module>
ModuleNotFoundError: No module named 'distutils'
CMake Error at cmake/FindSIP.cmake:43 (message):
  Failed to get Python3_SITELIB.  Error:
Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)

-- Configuring incomplete, errors occurred!</pre>

python313Packages.mkdocs-jupyter
<pre>Executing pythonImportsCheckPhase
Check whether the following modules can be imported: mkdocs_jupyter
Running phase: pytestCheckPhase
@nix { "action": "setPhase", "phase": "pytestCheckPhase" }
Executing pytestCheckPhase
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.4, pytest-8.3.5, pluggy-1.6.0 -- /nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/bin/python3.13
cachedir: .pytest_cache
rootdir: /build/mkdocs_jupyter-0.25.1
configfile: pyproject.toml
plugins: cov-nixpkgs-stub-1.0.0
collecting ...
collecting 11 items
collecting 18 items
collected 18 items

src/mkdocs_jupyter/tests/test_base_usage.py::test_notebook_renders[base-with-nbs-pys.yml] PASSED
src/mkdocs_jupyter/tests/test_base_usage.py::test_notebook_renders[base-with-nbs.yml] PASSED
src/mkdocs_jupyter/tests/test_base_usage.py::test_notebook_renders[base-with-pys.yml] </pre>

python313Packages.pygmo
<pre>[  9%] Building CXX object pygmo/CMakeFiles/core.dir/common_utils.cpp.o
[ 13%] Building CXX object pygmo/CMakeFiles/core.dir/common_base.cpp.o
[ 18%] Building CXX object pygmo/CMakeFiles/core.dir/island.cpp.o
[ 22%] Building CXX object pygmo/CMakeFiles/core.dir/docstrings.cpp.o
[ 27%] Building CXX object pygmo/CMakeFiles/core.dir/problem.cpp.o
[ 31%] Building CXX object pygmo/CMakeFiles/core.dir/expose_problems_0.cpp.o
[ 36%] Building CXX object pygmo/CMakeFiles/core.dir/r_policy.cpp.o
[ 40%] Building CXX object pygmo/CMakeFiles/core.dir/expose_islands.cpp.o
[ 50%] Building CXX object pygmo/CMakeFiles/core.dir/bfe.cpp.o
[ 54%] Building CXX object pygmo/CMakeFiles/core.dir/expose_problems_1.cpp.o
[ 59%] Building CXX object pygmo/CMakeFiles/core.dir/algorithm.cpp.o
[ 63%] Building CXX object pygmo/CMakeFiles/core.dir/expose_algorithms_0.cpp.o
[ 63%] Building CXX object pygmo/CMakeFiles/core.dir/expose_r_policies.cpp.o
[ 68%] Building CXX object pygmo/CMakeFiles/core.dir/expose_bfes.cpp.o
[ 72%] Building CXX object pygmo/CMakeFiles/core.dir/expose_algorithms_1.cpp.o
[ 77%] Building CXX object pygmo/CMakeFiles/core.dir/s_policy.cpp.o
[ 81%] Building CXX object pygmo/CMakeFiles/core.dir/topology.cpp.o
[ 86%] Building CXX object pygmo/CMakeFiles/core.dir/expose_topologies.cpp.o
[ 90%] Building CXX object pygmo/CMakeFiles/core.dir/expose_s_policies.cpp.o
[ 95%] Building CXX object pygmo/CMakeFiles/core.dir/handle_thread_py_exception.cpp.o</pre>

python313Packages.pynest2d
<pre>  are removed.  Run "cmake --help-policy CMP0148" for policy details.  Use
  the cmake_policy command to set the policy and suppress this warning.

Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)
This warning is for project developers.  Use -Wno-dev to suppress it.

-- Found PythonLibs: /nix/store/sd81bvmch7njdpwx3lkjslixcbj5mivz-python3-3.13.4/lib/libpython3.13.so (found suitable version "3.13.4", minimum required is "3.5")
Traceback (most recent call last):
  File "<string>", line 1, in <module>
    import distutils.sysconfig; print(distutils.sysconfig.get_python_lib(plat_specific = False, standard_lib = False))
    ^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named 'distutils'
CMake Error at cmake/FindSIP.cmake:43 (message):
  Failed to get Python3_SITELIB.  Error:
Call Stack (most recent call first):
  CMakeLists.txt:23 (find_package)

-- Configuring incomplete, errors occurred!</pre>

shogun
<pre>  999 | void StackLowerThanAddress(const void* ptr, bool* result) {
      |      ^~~~~~~~~~~~~~~~~~~~~
/build/source/build/GoogleMock/src/GoogleMock/googletest/src/gtest-death-test.cc:1007:7: note: 'dummy' declared here
 1007 |   int dummy;
      |       ^~~~~
[ 63%] Linking CXX static library /build/source/third_party/libs/gmock/libgmock.a
[ 63%] Built target gmock
make[1]: *** [CMakeFiles/Makefile2:545: src/shogun/CMakeFiles/libshogun.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 72%] Linking CXX static library /build/source/third_party/libs/gmock/libgtest.a
[ 72%] Built target gtest
[ 81%] Building CXX object googlemock/gtest/CMakeFiles/gtest_main.dir/src/gtest_main.cc.o
[ 90%] Linking CXX static library /build/source/third_party/libs/gmock/libgtest_main.a
[ 90%] Built target gtest_main
[100%] Linking CXX static library /build/source/third_party/libs/gmock/libgmock_main.a
[100%] Built target gmock_main
[  9%] No install step for 'GoogleMock'
[  9%] Completed 'GoogleMock'
[  9%] Built target GoogleMock
make: *** [Makefile:166: all] Error 2</pre>

stellarium
<pre>for more information.
[ 47%] Generating ../../translations/stellarium-planetary-features/he.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 47%] Generating ../../translations/stellarium-skycultures/id.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 47%] Building CXX object plugins/NavStars/src/CMakeFiles/NavStars-static.dir/NavStarsCalculator.cpp.o
[ 47%] Linking CXX static library libAngleMeasure.a
[ 47%] Generating ../../translations/stellarium/ro.qm
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
[ 47%] Built target AngleMeasure-static
[ 47%] Generating ui_nebulaTexturesDialog.h</pre>

super-slicer
<pre>/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/bits/stl_construct.h:196:2: note: in instantiation of function template specialization 'std::_Destroy_aux<false>::__destroy<Slic3r::ThickPolyline *>' requested here
  196 |         __destroy(__first, __last);
      |         ^
/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h:993:12: note: in instantiation of function template specialization 'std::_Destroy<Slic3r::ThickPolyline *>' requested here
  993 |       std::_Destroy(__first, __last);
      |            ^
/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/bits/stl_vector.h:748:7: note: in instantiation of function template specialization 'std::_Destroy<Slic3r::ThickPolyline *, Slic3r::ThickPolyline>' requested here
  748 |         std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish,
      |              ^
/build/source/src/libslic3r/Polyline.hpp:202:20: note: in instantiation of member function 'std::vector<Slic3r::ThickPolyline>::~vector' requested here
  202 |     ThickPolylines out;
      |                    ^
/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/bits/stl_construct.h:151:19: note: qualify call to silence this warning
  151 |       __pointer->~_Tp();
      |                   ^
8 warnings generated.
/nix/store/3awwcrqv9lpcq553zs2zb7y0mr5niswd-clang-wrapper-19.1.7/bin/clang++: line 268:  1189 Killed                  /nix/store/v5gysnyx66ap7kzf9mhas1wv5hrh2dmv-clang-19.1.7/bin/clang++ "@$responseFile"
make[2]: *** [src/libslic3r/CMakeFiles/libslic3r_cgal.dir/build.make:79: src/libslic3r/CMakeFiles/libslic3r_cgal.dir/MeshBoolean.cpp.o] Error 137
make[1]: *** [CMakeFiles/Makefile2:1438: src/libslic3r/CMakeFiles/libslic3r_cgal.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

super-slicer-beta
<pre>/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/bits/stl_construct.h:196:2: note: in instantiation of function template specialization 'std::_Destroy_aux<false>::__destroy<Slic3r::ThickPolyline *>' requested here
  196 |         __destroy(__first, __last);
      |         ^
/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/bits/alloc_traits.h:993:12: note: in instantiation of function template specialization 'std::_Destroy<Slic3r::ThickPolyline *>' requested here
  993 |       std::_Destroy(__first, __last);
      |            ^
/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/bits/stl_vector.h:748:7: note: in instantiation of function template specialization 'std::_Destroy<Slic3r::ThickPolyline *, Slic3r::ThickPolyline>' requested here
  748 |         std::_Destroy(this->_M_impl._M_start, this->_M_impl._M_finish,
      |              ^
/build/source/src/libslic3r/Geometry/../Polyline.hpp:202:20: note: in instantiation of member function 'std::vector<Slic3r::ThickPolyline>::~vector' requested here
  202 |     ThickPolylines out;
      |                    ^
/nix/store/sa7j7cddyblhcb3ch3ds10w7nw75yjj1-gcc-14.3.0/include/c++/14.3.0/bits/stl_construct.h:151:19: note: qualify call to silence this warning
  151 |       __pointer->~_Tp();
      |                   ^
8 warnings generated.
/nix/store/3awwcrqv9lpcq553zs2zb7y0mr5niswd-clang-wrapper-19.1.7/bin/clang++: line 268:  1224 Killed                  /nix/store/v5gysnyx66ap7kzf9mhas1wv5hrh2dmv-clang-19.1.7/bin/clang++ "@$responseFile"
make[2]: *** [src/libslic3r/CMakeFiles/libslic3r_cgal.dir/build.make:79: src/libslic3r/CMakeFiles/libslic3r_cgal.dir/MeshBoolean.cpp.o] Error 137
make[1]: *** [CMakeFiles/Makefile2:1438: src/libslic3r/CMakeFiles/libslic3r_cgal.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>
