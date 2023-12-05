From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdkafka: 2.2.0 -> 2.3.0
Date: Tue, 05 Dec 2023 00:11:50 +0000
Message-ID: <263612.c1839779587@nixpkgs.nixlore.dev>
In-Reply-To: <263612@nixpkgs.nixlore.dev>
References: <263612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263612#issuecomment-1839779587
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 263612` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages failed to build:

- ceph (ceph-dev)
- ceph-client
- ceph-csi
- ceph.dev (ceph-dev.dev)
- ceph.doc (ceph-dev.doc)
- libceph (ceph.lib ,libceph.dev ,libceph.doc ,libceph.lib ,libceph.man)
- ceph.man (ceph-dev.man)
- python310Packages.bytewax
- python310Packages.bytewax.dist
- python310Packages.streamz
- python310Packages.streamz.dist
- python311Packages.bytewax
- python311Packages.bytewax.dist
- python311Packages.streamz
- python311Packages.streamz.dist
- qemu_full
- qemu_full.debug
- qemu_full.ga
- sambaFull (samba4Full)
- sambaFull.dev (samba4Full.dev)
- sambaFull.man (samba4Full.man)

  112 packages built:

- baserow
- baserow.dist
- collectd
- dvc (python311Packages.dvc)
- dvc-with-remotes
- dvc-with-remotes.dist
- dvc.dist (python311Packages.dvc.dist)
- haskellPackages.haskakafka
- haskellPackages.haskakafka.doc
- haskellPackages.hw-kafka-client
- haskellPackages.hw-kafka-client.doc
- haskellPackages.hw-kafka-conduit
- haskellPackages.hw-kafka-conduit.doc
- haskellPackages.pipes-kafka
- haskellPackages.pipes-kafka.doc
- kafka-delta-ingest
- kcat
- libserdes
- libserdes.dev
- modern-cpp-kafka
- ntopng
- paperless-ngx
- php81Extensions.rdkafka
- php82Extensions.rdkafka
- php83Extensions.rdkafka
- python310Packages.celery
- python310Packages.celery-redbeat
- python310Packages.celery-redbeat.dist
- python310Packages.celery-singleton
- python310Packages.celery-singleton.dist
- python310Packages.celery.dist
- python310Packages.confluent-kafka
- python310Packages.confluent-kafka.dist
- python310Packages.django-celery-beat
- python310Packages.django-celery-beat.dist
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
- python311Packages.celery
- python311Packages.celery-redbeat
- python311Packages.celery-redbeat.dist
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
- python311Packages.dvc-task
- python311Packages.dvc-task.dist
- python311Packages.dvclive
- python311Packages.dvclive.dist
- python311Packages.flower
- python311Packages.flower.dist
- python311Packages.kombu
- python311Packages.kombu.dist
- rdkafka
- rsyslog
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
