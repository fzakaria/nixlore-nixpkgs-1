From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.qiskit*: update qiskit and remove deprecated packages
Date: Wed, 26 Nov 2025 13:50:38 +0000
Message-ID: <357208.c3581415950@nixpkgs.nixlore.dev>
In-Reply-To: <357208@nixpkgs.nixlore.dev>
References: <357208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357208#issuecomment-3581415950
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 357208`
Commit: [`40fb3af3c36eb478bfcb6c4b7ebdbfc9dce0cbe9`](https://github.com/NixOS/nixpkgs/commit/40fb3af3c36eb478bfcb6c4b7ebdbfc9dce0cbe9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40fb3af3c36eb478bfcb6c4b7ebdbfc9dce0cbe9..pull/357208/head))
Merge: [`17126bac6d584e011569e96a65caa93751faa6f9`](https://github.com/NixOS/nixpkgs/commit/17126bac6d584e011569e96a65caa93751faa6f9)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/19704874506

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python312Packages.qiskit-finance
- python312Packages.qiskit-finance.dist
- python312Packages.qiskit-nature
- python312Packages.qiskit-nature.dist
- python312Packages.qiskit-optimization
- python312Packages.qiskit-optimization.dist
- python313Packages.qiskit-finance
- python313Packages.qiskit-finance.dist
- python313Packages.qiskit-nature
- python313Packages.qiskit-nature.dist
- python313Packages.qiskit-optimization
- python313Packages.qiskit-optimization.dist

  :white_check_mark: 8 packages built:

- python312Packages.qiskit
- python312Packages.qiskit-aer
- python312Packages.qiskit-aer.dist
- python312Packages.qiskit.dist
- python313Packages.qiskit
- python313Packages.qiskit-aer
- python313Packages.qiskit-aer.dist
- python313Packages.qiskit.dist

---

Error logs: `x86_64-linux`

python312Packages.qiskit-nature
<pre>adding &#x27;qiskit_nature/second_q/transformers/freeze_core_transformer.py&#x27;
adding &#x27;qiskit_nature/testing/__init__.py&#x27;
adding &#x27;qiskit_nature/testing/random.py&#x27;
adding &#x27;qiskit_nature/utils/__init__.py&#x27;
adding &#x27;qiskit_nature/utils/linalg.py&#x27;
adding &#x27;qiskit_nature/utils/opt_einsum.py&#x27;
adding &#x27;qiskit_nature-0.7.2.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;qiskit_nature-0.7.2.dist-info/METADATA&#x27;
adding &#x27;qiskit_nature-0.7.2.dist-info/WHEEL&#x27;
adding &#x27;qiskit_nature-0.7.2.dist-info/top_level.txt&#x27;
adding &#x27;qiskit_nature-0.7.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built qiskit_nature-0.7.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for qiskit_nature-0.7.2-py3-none-any.whl
  - qiskit-algorithms not installed</pre>

python312Packages.qiskit-optimization
<pre>adding &#x27;qiskit_optimization/problems/variable.py&#x27;
adding &#x27;qiskit_optimization/translators/__init__.py&#x27;
adding &#x27;qiskit_optimization/translators/docplex_mp.py&#x27;
adding &#x27;qiskit_optimization/translators/gurobipy.py&#x27;
adding &#x27;qiskit_optimization/translators/ising.py&#x27;
adding &#x27;qiskit_optimization/translators/prettyprint.py&#x27;
adding &#x27;qiskit_optimization-0.6.1.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;qiskit_optimization-0.6.1.dist-info/METADATA&#x27;
adding &#x27;qiskit_optimization-0.6.1.dist-info/WHEEL&#x27;
adding &#x27;qiskit_optimization-0.6.1.dist-info/top_level.txt&#x27;
adding &#x27;qiskit_optimization-0.6.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built qiskit_optimization-0.6.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for qiskit_optimization-0.6.1-py3-none-any.whl
  - qiskit-algorithms not installed</pre>

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- python312Packages.qiskit-finance
- python312Packages.qiskit-finance.dist
- python312Packages.qiskit-nature
- python312Packages.qiskit-nature.dist
- python312Packages.qiskit-optimization
- python312Packages.qiskit-optimization.dist
- python313Packages.qiskit-finance
- python313Packages.qiskit-finance.dist
- python313Packages.qiskit-nature
- python313Packages.qiskit-nature.dist
- python313Packages.qiskit-optimization
- python313Packages.qiskit-optimization.dist

  :white_check_mark: 8 packages built:

- python312Packages.qiskit
- python312Packages.qiskit-aer
- python312Packages.qiskit-aer.dist
- python312Packages.qiskit.dist
- python313Packages.qiskit
- python313Packages.qiskit-aer
- python313Packages.qiskit-aer.dist
- python313Packages.qiskit.dist

---

Error logs: `aarch64-linux`

python312Packages.qiskit-nature
<pre>adding &#x27;qiskit_nature/second_q/transformers/freeze_core_transformer.py&#x27;
adding &#x27;qiskit_nature/testing/__init__.py&#x27;
adding &#x27;qiskit_nature/testing/random.py&#x27;
adding &#x27;qiskit_nature/utils/__init__.py&#x27;
adding &#x27;qiskit_nature/utils/linalg.py&#x27;
adding &#x27;qiskit_nature/utils/opt_einsum.py&#x27;
adding &#x27;qiskit_nature-0.7.2.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;qiskit_nature-0.7.2.dist-info/METADATA&#x27;
adding &#x27;qiskit_nature-0.7.2.dist-info/WHEEL&#x27;
adding &#x27;qiskit_nature-0.7.2.dist-info/top_level.txt&#x27;
adding &#x27;qiskit_nature-0.7.2.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built qiskit_nature-0.7.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for qiskit_nature-0.7.2-py3-none-any.whl
  - qiskit-algorithms not installed</pre>

python312Packages.qiskit-optimization
<pre>adding &#x27;qiskit_optimization/problems/variable.py&#x27;
adding &#x27;qiskit_optimization/translators/__init__.py&#x27;
adding &#x27;qiskit_optimization/translators/docplex_mp.py&#x27;
adding &#x27;qiskit_optimization/translators/gurobipy.py&#x27;
adding &#x27;qiskit_optimization/translators/ising.py&#x27;
adding &#x27;qiskit_optimization/translators/prettyprint.py&#x27;
adding &#x27;qiskit_optimization-0.6.1.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;qiskit_optimization-0.6.1.dist-info/METADATA&#x27;
adding &#x27;qiskit_optimization-0.6.1.dist-info/WHEEL&#x27;
adding &#x27;qiskit_optimization-0.6.1.dist-info/top_level.txt&#x27;
adding &#x27;qiskit_optimization-0.6.1.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built qiskit_optimization-0.6.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for qiskit_optimization-0.6.1-py3-none-any.whl
  - qiskit-algorithms not installed</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 16 packages failed to build:

- python312Packages.qiskit-aer
- python312Packages.qiskit-aer.dist
- python312Packages.qiskit-finance
- python312Packages.qiskit-finance.dist
- python312Packages.qiskit-nature
- python312Packages.qiskit-nature.dist
- python312Packages.qiskit-optimization
- python312Packages.qiskit-optimization.dist
- python313Packages.qiskit-aer
- python313Packages.qiskit-aer.dist
- python313Packages.qiskit-finance
- python313Packages.qiskit-finance.dist
- python313Packages.qiskit-nature
- python313Packages.qiskit-nature.dist
- python313Packages.qiskit-optimization
- python313Packages.qiskit-optimization.dist

  :white_check_mark: 4 packages built:

- python312Packages.qiskit
- python312Packages.qiskit.dist
- python313Packages.qiskit
- python313Packages.qiskit.dist

---

Error logs: `x86_64-darwin`

python312Packages.qiskit-aer
<pre>  File &quot;/nix/store/sw9f3cjcwax697g2izwjzz7s7vmv526v-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/setuptools_wrap.py&quot;, line 668, in setup
    cmkr.make(make_args, install_target=cmake_install_target, env=env)
  File &quot;/nix/store/sw9f3cjcwax697g2izwjzz7s7vmv526v-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/cmaker.py&quot;, line 696, in make
    self.make_impl(clargs=clargs, config=config, source_dir=source_dir, install_target=install_target, env=env)
  File &quot;/nix/store/sw9f3cjcwax697g2izwjzz7s7vmv526v-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/cmaker.py&quot;, line 741, in make_impl
    raise SKBuildError(msg)

An error occurred while building with CMake.
  Command:
    /nix/store/i7c7r2g0zycvi7wh3rnw1dx3aglbvw2d-cmake-4.1.2/bin/cmake --build . --target install --config Release --
  Install target:
    install
  Source directory:
    /nix/build/nix-12187-1365148011/source
  Working directory:
    /nix/build/nix-12187-1365148011/source/_skbuild/macosx-14.0-x86_64-3.12/cmake-build
Please check the install target is valid and see CMake&#x27;s output for more information.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.qiskit-aer
<pre>    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/kg8jg2qxbp6nkblfjmbhvh774jwl047f-python3.13-scikit-build-0.18.1/lib/python3.13/site-packages/skbuild/cmaker.py&quot;, line 696, in make
    self.make_impl(clargs=clargs, config=config, source_dir=source_dir, install_target=install_target, env=env)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/kg8jg2qxbp6nkblfjmbhvh774jwl047f-python3.13-scikit-build-0.18.1/lib/python3.13/site-packages/skbuild/cmaker.py&quot;, line 741, in make_impl
    raise SKBuildError(msg)

An error occurred while building with CMake.
  Command:
    /nix/store/i7c7r2g0zycvi7wh3rnw1dx3aglbvw2d-cmake-4.1.2/bin/cmake --build . --target install --config Release --
  Install target:
    install
  Source directory:
    /nix/build/nix-12187-1365148010/source
  Working directory:
    /nix/build/nix-12187-1365148010/source/_skbuild/macosx-14.0-x86_64-3.13/cmake-build
Please check the install target is valid and see CMake&#x27;s output for more information.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 16 packages failed to build:

- python312Packages.qiskit-aer
- python312Packages.qiskit-aer.dist
- python312Packages.qiskit-finance
- python312Packages.qiskit-finance.dist
- python312Packages.qiskit-nature
- python312Packages.qiskit-nature.dist
- python312Packages.qiskit-optimization
- python312Packages.qiskit-optimization.dist
- python313Packages.qiskit-aer
- python313Packages.qiskit-aer.dist
- python313Packages.qiskit-finance
- python313Packages.qiskit-finance.dist
- python313Packages.qiskit-nature
- python313Packages.qiskit-nature.dist
- python313Packages.qiskit-optimization
- python313Packages.qiskit-optimization.dist

  :white_check_mark: 4 packages built:

- python312Packages.qiskit
- python312Packages.qiskit.dist
- python313Packages.qiskit
- python313Packages.qiskit.dist

---

Error logs: `aarch64-darwin`

python312Packages.qiskit-aer
<pre>  File &quot;/nix/store/cbpj1hkm9dskc3c6sindygssi2bkynav-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/setuptools_wrap.py&quot;, line 668, in setup
    cmkr.make(make_args, install_target=cmake_install_target, env=env)
  File &quot;/nix/store/cbpj1hkm9dskc3c6sindygssi2bkynav-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/cmaker.py&quot;, line 696, in make
    self.make_impl(clargs=clargs, config=config, source_dir=source_dir, install_target=install_target, env=env)
  File &quot;/nix/store/cbpj1hkm9dskc3c6sindygssi2bkynav-python3.12-scikit-build-0.18.1/lib/python3.12/site-packages/skbuild/cmaker.py&quot;, line 741, in make_impl
    raise SKBuildError(msg)

An error occurred while building with CMake.
  Command:
    /nix/store/0v5vpvwbl94qv9447jz995i4n9mx4l63-cmake-4.1.2/bin/cmake --build . --target install --config Release --
  Install target:
    install
  Source directory:
    /nix/build/nix-6151-292675415/source
  Working directory:
    /nix/build/nix-6151-292675415/source/_skbuild/macosx-14.0-arm64-3.12/cmake-build
Please check the install target is valid and see CMake&#x27;s output for more information.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.qiskit-aer
<pre>    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9cil73z55ni74nqzq4f56hm83almgj4g-python3.13-scikit-build-0.18.1/lib/python3.13/site-packages/skbuild/cmaker.py&quot;, line 696, in make
    self.make_impl(clargs=clargs, config=config, source_dir=source_dir, install_target=install_target, env=env)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/9cil73z55ni74nqzq4f56hm83almgj4g-python3.13-scikit-build-0.18.1/lib/python3.13/site-packages/skbuild/cmaker.py&quot;, line 741, in make_impl
    raise SKBuildError(msg)

An error occurred while building with CMake.
  Command:
    /nix/store/0v5vpvwbl94qv9447jz995i4n9mx4l63-cmake-4.1.2/bin/cmake --build . --target install --config Release --
  Install target:
    install
  Source directory:
    /nix/build/nix-6151-292675416/source
  Working directory:
    /nix/build/nix-6151-292675416/source/_skbuild/macosx-14.0-arm64-3.13/cmake-build
Please check the install target is valid and see CMake&#x27;s output for more information.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
