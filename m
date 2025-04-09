From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytest-retry: init at 1.7.0
Date: Wed, 09 Apr 2025 14:42:23 +0000
Message-ID: <397198.c2789980472@nixpkgs.nixlore.dev>
In-Reply-To: <397198@nixpkgs.nixlore.dev>
References: <397198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397198#issuecomment-2789980472
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 397198`

---
### `x86_64-linux`

  :fast_forward: 24 packages marked as broken and skipped:

- python312Packages.dvc-gdrive
- python312Packages.dvc-gdrive.dist
- python312Packages.pulumi
- python312Packages.pulumi-aws
- python312Packages.pulumi-aws-native
- python312Packages.pulumi-aws-native.dist
- python312Packages.pulumi-aws.dist
- python312Packages.pulumi-azure-native
- python312Packages.pulumi-azure-native.dist
- python312Packages.pulumi-command
- python312Packages.pulumi-command.dist
- python312Packages.pulumi-hcloud
- python312Packages.pulumi-hcloud.dist
- python312Packages.pulumi-random
- python312Packages.pulumi-random.dist
- python312Packages.pulumi.dev
- python312Packages.pulumi.dist
- python313Packages.pulumi
- python313Packages.pulumi-aws
- python313Packages.pulumi-aws.dist
- python313Packages.pulumi.dev
- python313Packages.pulumi.dist
- python313Packages.swh-scheduler
- python313Packages.swh-scheduler.dist

  :x: 18 packages failed to build:

- sourcehut.buildsrht
- sourcehut.buildsrht.dist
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

  :white_check_mark: 111 packages built:

- authentik
- dvc (python312Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python312Packages.dvc.dist)
- glitchtip
- home-assistant-component-tests.debugpy
- home-assistant-component-tests.evohome
- paperless-ngx
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python312Packages.celery
- python312Packages.celery-batches
- python312Packages.celery-batches.dist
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
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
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
- python312Packages.evohome-async
- python312Packages.evohome-async.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.pytest-celery
- python312Packages.pytest-celery.dist
- python312Packages.pytest-retry
- python312Packages.pytest-retry.dist
- python312Packages.swh-scheduler
- python312Packages.swh-scheduler.dist
- python312Packages.tenant-schemas-celery
- python312Packages.tenant-schemas-celery.dist
- python313Packages.celery
- python313Packages.celery-batches
- python313Packages.celery-batches.dist
- python313Packages.celery-redbeat
- python313Packages.celery-redbeat.dist
- python313Packages.celery-singleton
- python313Packages.celery-singleton.dist
- python313Packages.celery.dist
- python313Packages.debugpy
- python313Packages.debugpy.dist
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
- python313Packages.evohome-async
- python313Packages.evohome-async.dist
- python313Packages.flower
- python313Packages.flower.dist
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.opentelemetry-instrumentation-celery.dist
- python313Packages.pytest-celery
- python313Packages.pytest-celery.dist
- python313Packages.pytest-retry
- python313Packages.pytest-retry.dist
- python313Packages.tenant-schemas-celery
- python313Packages.tenant-schemas-celery.dist
- sourcehut.coresrht
- sourcehut.coresrht.dist
- swh
- vscode-extensions.ms-python.python
- weblate
- weblate.dist
- weblate.static
