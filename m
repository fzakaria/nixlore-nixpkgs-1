From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] azure-cli: 2.74.0 -> 2.75.0
Date: Tue, 01 Jul 2025 09:55:49 +0000
Message-ID: <421401.c3023099696@nixpkgs.nixlore.dev>
In-Reply-To: <421401@nixpkgs.nixlore.dev>
References: <421401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421401#issuecomment-3023099696
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421401`
Commit: `f00bb70b0768ccfa9b8ab441df0dffa376141e10`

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

  :white_check_mark: 69 packages built:

- azure-cli
- azure-cli-extensions.aem
- azure-cli-extensions.aem.dist
- azure-cli-extensions.aks-preview
- azure-cli-extensions.aks-preview.dist
- azure-cli-extensions.amg
- azure-cli-extensions.amg.dist
- azure-cli-extensions.amlfs
- azure-cli-extensions.amlfs.dist
- azure-cli-extensions.apic-extension
- azure-cli-extensions.apic-extension.dist
- azure-cli-extensions.appservice-kube
- azure-cli-extensions.appservice-kube.dist
- azure-cli-extensions.azure-firewall
- azure-cli-extensions.azure-firewall.dist
- azure-cli-extensions.bastion
- azure-cli-extensions.bastion.dist
- azure-cli-extensions.cloudhsm
- azure-cli-extensions.cloudhsm.dist
- azure-cli-extensions.confluent
- azure-cli-extensions.confluent.dist
- azure-cli-extensions.data-transfer
- azure-cli-extensions.data-transfer.dist
- azure-cli-extensions.dependency-map
- azure-cli-extensions.dependency-map.dist
- azure-cli-extensions.dns-resolver
- azure-cli-extensions.dns-resolver.dist
- azure-cli-extensions.elastic-san
- azure-cli-extensions.elastic-san.dist
- azure-cli-extensions.managednetworkfabric
- azure-cli-extensions.managednetworkfabric.dist
- azure-cli-extensions.mcc
- azure-cli-extensions.mcc.dist
- azure-cli-extensions.neon
- azure-cli-extensions.neon.dist
- azure-cli-extensions.notification-hub
- azure-cli-extensions.notification-hub.dist
- azure-cli-extensions.providerhub
- azure-cli-extensions.providerhub.dist
- azure-cli-extensions.qumulo
- azure-cli-extensions.qumulo.dist
- azure-cli-extensions.scvmm
- azure-cli-extensions.scvmm.dist
- azure-cli-extensions.storage-actions
- azure-cli-extensions.storage-actions.dist
- azure-cli-extensions.vme
- azure-cli-extensions.vme.dist
- azure-cli-extensions.vmware
- azure-cli-extensions.vmware.dist
- azure-cli-extensions.workload-orchestration
- azure-cli-extensions.workload-orchestration.dist
- azure-cli-extensions.zones
- azure-cli-extensions.zones.dist
- azure-cli.dist
- prowler
- prowler.dist
- python312Packages.azure-datalake-store
- python312Packages.azure-datalake-store.dist
- python312Packages.azure-mgmt-containerservice
- python312Packages.azure-mgmt-containerservice.dist
- python312Packages.azure-multiapi-storage
- python312Packages.azure-multiapi-storage.dist
- python313Packages.azure-datalake-store
- python313Packages.azure-datalake-store.dist
- python313Packages.azure-mgmt-containerservice
- python313Packages.azure-mgmt-containerservice.dist
- python313Packages.azure-multiapi-storage
- python313Packages.azure-multiapi-storage.dist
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
= 1 failed, 523 passed, 3 skipped, 3 deselected, 702 warnings in 64.52s (0:01:04) =</pre>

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
==== 1 failed, 523 passed, 3 skipped, 3 deselected, 704 warnings in 47.80s =====</pre>

Quite some breakage through the datalake-store upgrade.. :/
