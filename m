From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 2.5.3 -> 2.6.0
Date: Sat, 02 Nov 2024 18:08:14 +0000
Message-ID: <347895.c2453066830@nixpkgs.nixlore.dev>
In-Reply-To: <347895@nixpkgs.nixlore.dev>
References: <347895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347895#issuecomment-2453066830
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 347895`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- baserow
- baserow.dist

  :x: 27 packages failed to build:

- kafka-delta-ingest
- materialize
- paperless-ngx
- python311Packages.bytewax
- python311Packages.bytewax.dist
- python311Packages.celery-redbeat
- python311Packages.celery-redbeat.dist
- python311Packages.mmcv
- python311Packages.mmcv.dist
- python311Packages.mmengine
- python311Packages.mmengine.dist
- python311Packages.streamz
- python311Packages.streamz.dist
- python312Packages.bytewax
- python312Packages.bytewax.dist
- python312Packages.celery-redbeat
- python312Packages.celery-redbeat.dist
- python312Packages.mmcv
- python312Packages.mmcv.dist
- python312Packages.mmengine
- python312Packages.mmengine.dist
- quickgui
- quickgui.debug
- quickgui.pubcache
- weblate
- weblate.dist
- weblate.static

  :white_check_mark: 139 packages built:

- authentik
- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- collectd
- dvc (python312Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python312Packages.dvc.dist)
- haskellPackages.haskakafka
- haskellPackages.haskakafka.doc
- haskellPackages.hw-kafka-client
- haskellPackages.hw-kafka-client.doc
- kcat
- libserdes
- libserdes.dev
- modern-cpp-kafka
- ntopng
- php81Extensions.rdkafka
- php82Extensions.rdkafka
- php83Extensions.rdkafka
- php84Extensions.rdkafka
- pretalx
- pretalx.dist
- pretalx.static
- pretix
- pretix.dist
- python311Packages.celery
- python311Packages.celery-singleton
- python311Packages.celery-singleton.dist
- python311Packages.celery.dist
- python311Packages.confluent-kafka
- python311Packages.confluent-kafka.dist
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
- python311Packages.dvc
- python311Packages.dvc-gdrive
- python311Packages.dvc-gdrive.dist
- python311Packages.dvc-hdfs
- python311Packages.dvc-hdfs.dist
- python311Packages.dvc-task
- python311Packages.dvc-task.dist
- python311Packages.dvc.dist
- python311Packages.dvclive
- python311Packages.dvclive.dist
- python311Packages.flower
- python311Packages.flower.dist
- python311Packages.kombu
- python311Packages.kombu.dist
- python311Packages.nameko
- python311Packages.nameko.dist
- python311Packages.opentelemetry-instrumentation-celery
- python311Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.celery
- python312Packages.celery-singleton
- python312Packages.celery-singleton.dist
- python312Packages.celery.dist
- python312Packages.confluent-kafka
- python312Packages.confluent-kafka.dist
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
- python312Packages.dvc-gdrive
- python312Packages.dvc-gdrive.dist
- python312Packages.dvc-hdfs
- python312Packages.dvc-hdfs.dist
- python312Packages.dvc-task
- python312Packages.dvc-task.dist
- python312Packages.dvclive
- python312Packages.dvclive.dist
- python312Packages.flower
- python312Packages.flower.dist
- python312Packages.kombu
- python312Packages.kombu.dist
- python312Packages.nameko
- python312Packages.nameko.dist
- python312Packages.opentelemetry-instrumentation-celery
- python312Packages.opentelemetry-instrumentation-celery.dist
- python312Packages.streamz
- python312Packages.streamz.dist
- qemu_full
- qemu_full.debug
- qemu_full.ga
- quickemu
- rdkafka
- rsyslog
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)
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
- syslogng
- syslogng.man
- vector
