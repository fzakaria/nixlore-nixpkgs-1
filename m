From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-datalake-store: 0.0.53 -> 1.0.1
Date: Tue, 01 Jul 2025 10:50:46 +0000
Message-ID: <421461.c3023372063@nixpkgs.nixlore.dev>
In-Reply-To: <421461@nixpkgs.nixlore.dev>
References: <421461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421461#issuecomment-3023372063
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421461`
Commit: `f236973034632a555f6b5e39dc69c2aef581db85`

---
### `x86_64-linux`

  :x: 41 packages failed to build:

- browsr
- browsr.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- python312Packages.adlfs
- python312Packages.adlfs.dist
- python312Packages.bash-kernel
- python312Packages.bash-kernel.dist
- python312Packages.coffea
- python312Packages.coffea.dist
- python312Packages.dvc-azure
- python312Packages.dvc-azure.dist
- python312Packages.fastjet
- python312Packages.fastjet.dist
- python312Packages.papermill
- python312Packages.papermill.dist
- python312Packages.pins
- python312Packages.pins.dist
- python312Packages.planetary-computer
- python312Packages.planetary-computer.dist
- python312Packages.vector
- python312Packages.vector.dist
- python313Packages.adlfs
- python313Packages.adlfs.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.coffea
- python313Packages.coffea.dist
- python313Packages.dvc-azure
- python313Packages.dvc-azure.dist
- python313Packages.fastjet
- python313Packages.fastjet.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.planetary-computer
- python313Packages.planetary-computer.dist
- python313Packages.vector
- python313Packages.vector.dist
- xeus-cling

  :white_check_mark: 7 packages built:

- azure-cli
- azure-cli.dist
- python312Packages.azure-datalake-store
- python312Packages.azure-datalake-store.dist
- python313Packages.azure-datalake-store
- python313Packages.azure-datalake-store.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `x86_64-linux`

python312Packages.adlfs
<pre>adding 'adlfs/tests/test_fetch_range.py'
adding 'adlfs/tests/test_loop.py'
adding 'adlfs/tests/test_pickling.py'
adding 'adlfs/tests/test_spec.py'
adding 'adlfs/tests/test_uri_format.py'
adding 'adlfs-2024.12.0.dist-info/licenses/LICENSE.txt'
adding 'adlfs-2024.12.0.dist-info/METADATA'
adding 'adlfs-2024.12.0.dist-info/WHEEL'
adding 'adlfs-2024.12.0.dist-info/entry_points.txt'
adding 'adlfs-2024.12.0.dist-info/top_level.txt'
adding 'adlfs-2024.12.0.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built adlfs-2024.12.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for adlfs-2024.12.0-py3-none-any.whl
  - azure-datalake-store<0.1,>=0.0.53 not satisfied by version 1.0.1</pre>

python312Packages.papermill
<pre>papermill/tests/test_execute.py: 25 warnings
papermill/tests/test_inspect.py: 9 warnings
papermill/tests/test_parameterize.py: 6 warnings
  /build/source/papermill/parameterize.py:26: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    "current_datetime_utc": datetime.utcnow(),

papermill/tests/test_iorw.py::TestPapermillIO::test_read
papermill/tests/test_iorw.py::TestPapermillIO::test_write
  /build/source/papermill/iorw.py:149: UserWarning: the file is not specified with any extension : path
    warnings.warn(f"the file is not specified with any extension : {os.path.basename(path)}")

papermill/tests/test_iorw.py::TestPapermillIO::test_read_stdin
papermill/tests/test_iorw.py::TestPapermillIO::test_write_stdout
  /build/source/papermill/iorw.py:149: UserWarning: the file is not specified with any extension : -
    warnings.warn(f"the file is not specified with any extension : {os.path.basename(path)}")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED papermill/tests/test_adl.py::ADLTest::test_create_adapter - AttributeError: <module 'azure.datalake.store.lib' from '/nix/store/9ipxcah...
==== 1 failed, 523 passed, 3 skipped, 3 deselected, 703 warnings in 49.69s =====</pre>

python313Packages.papermill
<pre>papermill/tests/test_execute.py: 25 warnings
papermill/tests/test_inspect.py: 9 warnings
papermill/tests/test_parameterize.py: 6 warnings
  /build/source/papermill/parameterize.py:26: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
    "current_datetime_utc": datetime.utcnow(),

papermill/tests/test_iorw.py::TestPapermillIO::test_read
papermill/tests/test_iorw.py::TestPapermillIO::test_write
  /build/source/papermill/iorw.py:149: UserWarning: the file is not specified with any extension : path
    warnings.warn(f"the file is not specified with any extension : {os.path.basename(path)}")

papermill/tests/test_iorw.py::TestPapermillIO::test_read_stdin
papermill/tests/test_iorw.py::TestPapermillIO::test_write_stdout
  /build/source/papermill/iorw.py:149: UserWarning: the file is not specified with any extension : -
    warnings.warn(f"the file is not specified with any extension : {os.path.basename(path)}")

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED papermill/tests/test_adl.py::ADLTest::test_create_adapter - AttributeError: <module 'azure.datalake.store.lib' from '/nix/store/rvdw5vk...
==== 1 failed, 523 passed, 3 skipped, 3 deselected, 702 warnings in 52.81s =====</pre>
