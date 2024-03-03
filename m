From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.uamqp: add patches for CVE-2024-25110 & CVE-2024-27099
Date: Sun, 03 Mar 2024 17:28:29 +0000
Message-ID: <293035.r1913046982@nixpkgs.nixlore.dev>
In-Reply-To: <293035@nixpkgs.nixlore.dev>
References: <293035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293035#pullrequestreview-1913046982
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking good, no new failures.

Result of `nixpkgs-review pr 293035` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python312Packages.azure-servicebus
- python312Packages.azure-servicebus.dist

  2 packages failed to build:

- sourcehut.todosrht
- sourcehut.todosrht.dist

  69 packages built:

- authentik
- baserow
- baserow.dist
- dvc (python311Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python311Packages.dvc.dist)
- paperless-ngx
- pretalx
- pretalx.dist
- pretalx.static
- python311Packages.azure-servicebus
- python311Packages.azure-servicebus.dist
- python311Packages.celery
- python311Packages.celery-redbeat
- python311Packages.celery-redbeat.dist
- python311Packages.celery-singleton
- python311Packages.celery-singleton.dist
- python311Packages.celery.dist
- python311Packages.django-celery-beat
- python311Packages.django-celery-beat.dist
- python311Packages.django-celery-email
- python311Packages.django-celery-email.dist
- python311Packages.django-celery-results
- python311Packages.django-celery-results.dist
- python311Packages.django-google-analytics-app
- python311Packages.django-google-analytics-app.dist
- python311Packages.django-health-check
- python311Packages.django-health-check.dist
- python311Packages.django-raster
- python311Packages.django-raster.dist
- python311Packages.djmail
- python311Packages.djmail.dist
- python311Packages.dvc-gdrive
- python311Packages.dvc-gdrive.dist
- python311Packages.dvc-hdfs
- python311Packages.dvc-hdfs.dist
- python311Packages.dvc-task
- python311Packages.dvc-task.dist
- python311Packages.dvclive
- python311Packages.dvclive.dist
- python311Packages.flower
- python311Packages.flower.dist
- python311Packages.kombu
- python311Packages.kombu.dist
- python311Packages.nameko
- python311Packages.nameko.dist
- python311Packages.uamqp
- python311Packages.uamqp.dist
- python312Packages.uamqp
- python312Packages.uamqp.dist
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

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
