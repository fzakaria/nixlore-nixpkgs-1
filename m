From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [23.11] python311Packages.uamqp: add patches for CVE-2024-25110 & CVE-2024-27099
Date: Fri, 08 Mar 2024 20:46:37 +0000
Message-ID: <293099.r1925808345@nixpkgs.nixlore.dev>
In-Reply-To: <293099@nixpkgs.nixlore.dev>
References: <293099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293099#pullrequestreview-1925808345
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Patches looks fine, everything builds (no new failures).

Result of `nixpkgs-review pr 293099` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- baserow
- baserow.dist
- python310Packages.django-celery-beat
- python310Packages.django-celery-beat.dist
- python311Packages.django-celery-beat
- python311Packages.django-celery-beat.dist

  87 packages built:

- dvc (python311Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python311Packages.dvc.dist)
- paperless-ngx
- python310Packages.azure-servicebus
- python310Packages.azure-servicebus.dist
- python310Packages.celery
- python310Packages.celery-redbeat
- python310Packages.celery-redbeat.dist
- python310Packages.celery-singleton
- python310Packages.celery-singleton.dist
- python310Packages.celery.dist
- python310Packages.django-celery-email
- python310Packages.django-celery-email.dist
- python310Packages.django-celery-results
- python310Packages.django-celery-results.dist
- python310Packages.django-google-analytics-app
- python310Packages.django-google-analytics-app.dist
- python310Packages.django-health-check
- python310Packages.django-health-check.dist
- python310Packages.django-raster
- python310Packages.django-raster.dist
- python310Packages.djmail
- python310Packages.djmail.dist
- python310Packages.dvc
- python310Packages.dvc-task
- python310Packages.dvc-task.dist
- python310Packages.dvc.dist
- python310Packages.dvclive
- python310Packages.dvclive.dist
- python310Packages.flower
- python310Packages.flower.dist
- python310Packages.kombu
- python310Packages.kombu.dist
- python310Packages.uamqp
- python310Packages.uamqp.dist
- python311Packages.azure-servicebus
- python311Packages.azure-servicebus.dist
- python311Packages.celery
- python311Packages.celery-redbeat
- python311Packages.celery-redbeat.dist
- python311Packages.celery-singleton
- python311Packages.celery-singleton.dist
- python311Packages.celery.dist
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
- python311Packages.dvc-task
- python311Packages.dvc-task.dist
- python311Packages.dvclive
- python311Packages.dvclive.dist
- python311Packages.flower
- python311Packages.flower.dist
- python311Packages.kombu
- python311Packages.kombu.dist
- python311Packages.uamqp
- python311Packages.uamqp.dist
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

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
