From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages_[14-17].lldb: fix build with clang-19
Date: Wed, 15 Jan 2025 07:11:07 +0000
Message-ID: <373938.c2591801835@nixpkgs.nixlore.dev>
In-Reply-To: <373938@nixpkgs.nixlore.dev>
References: <373938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373938#issuecomment-2591801835
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 373938`

---
### `aarch64-darwin`

  :fast_forward: 22 packages marked as broken and skipped:

- baserow
- baserow.dist
- froide
- froide.dist
- lldb_12
- lldb_12.dev
- lldb_13
- lldb_13.dev
- llvmPackages_12.lldb
- llvmPackages_12.lldb.dev
- llvmPackages_12.lldbPlugins.llef
- llvmPackages_13.lldb
- llvmPackages_13.lldb.dev
- llvmPackages_13.lldbPlugins.llef
- python312Packages.dvc-gdrive
- python312Packages.dvc-gdrive.dist
- python312Packages.froide
- python312Packages.froide.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist

  :x: 33 packages failed to build:

- paperless-ngx
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python313Packages.celery
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.django-celery-beat
- python313Packages.django-celery-beat.dist
- python313Packages.django-celery-email
- python313Packages.django-celery-email.dist
- python313Packages.django-celery-results
- python313Packages.django-celery-results.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.django-google-analytics-app
- python313Packages.django-google-analytics-app.dist
- python313Packages.django-health-check
- python313Packages.django-health-check.dist
- python313Packages.django-raster
- python313Packages.django-raster.dist
- python313Packages.djmail
- python313Packages.djmail.dist
- python313Packages.dvc-task
- python313Packages.dvc-task.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist

  :white_check_mark: 91 packages built:

- dvc (python312Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python312Packages.dvc.dist)
- lldb (llvmPackages.lldb ,llvmPackages_19.lldb ,vscode-extensions.llvm-org.lldb-vscode)
- lldb.dev (llvmPackages.lldb.dev ,llvmPackages_19.lldb.dev ,vscode-extensions.llvm-org.lldb-vscode.dev)
- lldb_14 (llvmPackages_14.lldb)
- lldb_14.dev (llvmPackages_14.lldb.dev)
- lldb_15 (llvmPackages_15.lldb)
- lldb_15.dev (llvmPackages_15.lldb.dev)
- lldb_16 (llvmPackages_16.lldb)
- lldb_16.dev (llvmPackages_16.lldb.dev)
- lldb_17 (llvmPackages_17.lldb)
- lldb_17.dev (llvmPackages_17.lldb.dev)
- lldb_18 (llvmPackages_18.lldb)
- lldb_18.dev (llvmPackages_18.lldb.dev)
- lldb_19
- lldb_19.dev
- llvmPackages.lldb-manpages (llvmPackages_19.lldb-manpages)
- llvmPackages.lldbPlugins.llef (llvmPackages_19.lldbPlugins.llef)
- llvmPackages_14.lldbPlugins.llef
- llvmPackages_15.lldb-manpages
- llvmPackages_15.lldbPlugins.llef
- llvmPackages_16.lldb-manpages
- llvmPackages_16.lldbPlugins.llef
- llvmPackages_17.lldb-manpages
- llvmPackages_17.lldbPlugins.llef
- llvmPackages_18.lldb-manpages
- llvmPackages_18.lldbPlugins.llef
- python312Packages.celery
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.celery-singleton
- python312Packages.celery-singleton.dist
- python312Packages.celery.dist
- python312Packages.debugpy
- python312Packages.debugpy.dist
- python312Packages.django-celery-beat
- python312Packages.django-celery-beat.dist
- python312Packages.django-celery-email
- python312Packages.django-celery-email.dist
- python312Packages.django-celery-results
- python312Packages.django-celery-results.dist
- python312Packages.django-google-analytics-app
- python312Packages.django-google-analytics-app.dist
- python312Packages.django-health-check
- python312Packages.django-health-check.dist
- python312Packages.django-raster
- python312Packages.django-raster.dist
- python312Packages.djmail
- python312Packages.djmail.dist
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-task
- python312Packages.dvc-task.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.pytest-celery
- python312Packages.pytest-celery.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python313Packages.debugpy
- python313Packages.debugpy.dist
- python313Packages.pytest-celery
- python313Packages.pytest-celery.dist
- sourcehut.buildsrht
- sourcehut.buildsrht.dist
- sourcehut.coresrht
- sourcehut.coresrht.dist
- sourcehut.gitsrht
- sourcehut.gitsrht.dist
- sourcehut.hgsrht
- sourcehut.hgsrht.dist
- sourcehut.hubsrht
- sourcehut.hubsrht.dist
- sourcehut.listssrht
- sourcehut.listssrht.dist
- sourcehut.mansrht
- sourcehut.mansrht.dist
- sourcehut.metasrht
- sourcehut.metasrht.dist
- sourcehut.pastesrht
- sourcehut.pastesrht.dist
- sourcehut.todosrht
- sourcehut.todosrht.dist
- vscode-extensions.ms-python.python
- vscode-extensions.vadimcn.vscode-lldb

all failures fail on master except for Django-fileingcabnet which fails due to running in the sandbox -- it only rebuilt because `installCheckPhase` strings for lldb-19 changed so can be ignored given llldb-19 doesn't even run `installCheckPhase`.
✔  python3.12-django-filingcabinet-0-unstable-2024-11-15  2025-01-11  https://hydra.nixos.org/build/285059319

✖ (Dependency failed)  paperless-ngx-2.13.5  2025-01-11  https://hydra.nixos.org/build/285097429
✖ (Dependency failed)  python3.13-celery-5.4.0  2025-01-15  https://hydra.nixos.org/build/285058135
✖ (Dependency failed)  python3.13-celery-redbeat-2.2.0  2025-01-15  https://hydra.nixos.org/build/285058914
✖ (Dependency failed)  python3.13-celery-singleton-0.3.1  2025-01-15  https://hydra.nixos.org/build/285058713
✖ (Dependency failed)  python3.13-django-celery-beat-2.7.0  2025-01-15  https://hydra.nixos.org/build/285058122
✖ (Dependency failed)  python3.13-django-celery-email-3.0.0  2025-01-15  https://hydra.nixos.org/build/285059049
✖ (Dependency failed)  python3.13-django-celery-results-2.5.1  2025-01-15  https://hydra.nixos.org/build/285057935
✖ (Dependency failed)  python3.13-django-filingcabinet-0-unstable-2024-11-15  2025-01-15  https://hydra.nixos.org/build/285058846
✖ (Dependency failed)  python3.13-django-google-analytics-app-6.0.0  2025-01-15  https://hydra.nixos.org/build/285058231
✖ (Dependency failed)  python3.13-django-health-check-3.18.3  2025-01-15  https://hydra.nixos.org/build/285059117
✖ (Dependency failed)  python3.13-django-raster-0.8.1  2025-01-15  https://hydra.nixos.org/build/285058599
✖ (Dependency failed)  python3.13-djmail-2.0.0  2025-01-15  https://hydra.nixos.org/build/285058376
✖ (Dependency failed)  python3.13-dvc-task-0.40.2  2025-01-15  https://hydra.nixos.org/build/285058773
✖ (Dependency failed)  python3.13-flower-2.0.1  2025-01-15  https://hydra.nixos.org/build/285057850
✖ (Dependency failed)  python3.13-opentelemetry-instrumentation-celery-0.48b0  2025-01-15  https://hydra.nixos.org/build/285057775
✖ (Dependency failed)  python3.13-tenant-schemas-celery-3.0.0  2025-01-15  https://hydra.nixos.org/build/285058077
