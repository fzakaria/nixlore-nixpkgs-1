From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.fastavro: 1.9.5 -> 1.9.7
Date: Sat, 07 Sep 2024 00:40:46 +0000
Message-ID: <339959.c2334971829@nixpkgs.nixlore.dev>
In-Reply-To: <339959@nixpkgs.nixlore.dev>
References: <339959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339959#issuecomment-2334971829
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 339959` at cb1b6ee0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python311Packages.apache-beam
- python311Packages.dm-sonnet
- python311Packages.tensorflow-datasets
- python312Packages.apache-beam

  2 packages failed to build:

- python311Packages.dissect-cobaltstrike <https://gist.github.com/natsukium/4ba6983fff110c583a8536b2dbc4b557>
- python312Packages.dissect-cobaltstrike <https://gist.github.com/natsukium/5ff3c42ebdf20de06541069f0ae39102>

  76 packages built successfully:

- acquire (python312Packages.acquire)
- authentik
- dvc (python312Packages.dvc)
- dvc-with-remotes
- paperless-ngx
- pretalx
- pretalx.static
- pretix
- python311Packages.acquire
- python311Packages.bytewax
- python311Packages.celery
- python311Packages.celery-redbeat
- python311Packages.celery-singleton
- python311Packages.cohere
- python311Packages.confluent-kafka
- python311Packages.dissect
- python311Packages.dissect-target
- python311Packages.django-celery-beat
- python311Packages.django-celery-email
- python311Packages.django-celery-results
- python311Packages.django-google-analytics-app
- python311Packages.django-health-check
- python311Packages.django-raster
- python311Packages.djmail
- python311Packages.dvc
- python311Packages.dvc-gdrive
- python311Packages.dvc-hdfs
- python311Packages.dvc-task
- python311Packages.dvclive
- python311Packages.fastavro
- python311Packages.flow-record
- python311Packages.flower
- python311Packages.hdfs
- python311Packages.kombu
- python311Packages.llmx
- python311Packages.nameko
- python311Packages.streamz
- python312Packages.bytewax
- python312Packages.celery
- python312Packages.celery-redbeat
- python312Packages.celery-singleton
- python312Packages.cohere
- python312Packages.confluent-kafka
- python312Packages.dissect
- python312Packages.dissect-target
- python312Packages.django-celery-beat
- python312Packages.django-celery-email
- python312Packages.django-celery-results
- python312Packages.django-google-analytics-app
- python312Packages.django-health-check
- python312Packages.django-raster
- python312Packages.djmail
- python312Packages.dvc-gdrive
- python312Packages.dvc-hdfs
- python312Packages.dvc-task
- python312Packages.dvclive
- python312Packages.fastavro
- python312Packages.flow-record
- python312Packages.flower
- python312Packages.hdfs
- python312Packages.kombu
- python312Packages.llmx
- python312Packages.nameko
- python312Packages.streamz
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
- weblate
- weblate.static

--------

Result of `nixpkgs-review pr 339959` at cb1b6ee0 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python311Packages.apache-beam
- python311Packages.bytewax
- python312Packages.apache-beam
- python312Packages.bytewax

  54 packages failed to build:

- dvc (python312Packages.dvc)
- dvc-with-remotes
- paperless-ngx
- python311Packages.celery
- python311Packages.celery-redbeat
- python311Packages.celery-singleton
- python311Packages.confluent-kafka <https://gist.github.com/natsukium/494bcecf201576fb28212c5c704176db>
- python311Packages.dissect-cobaltstrike <https://gist.github.com/natsukium/94bae3aa40bc0fb4b5503073c6fbabe2>
- python311Packages.django-celery-beat
- python311Packages.django-celery-email
- python311Packages.django-celery-results
- python311Packages.django-google-analytics-app
- python311Packages.django-health-check
- python311Packages.django-raster
- python311Packages.djmail
- python311Packages.dvc
- python311Packages.dvc-gdrive
- python311Packages.dvc-hdfs
- python311Packages.dvc-task
- python311Packages.dvclive
- python311Packages.flower
- python311Packages.kombu
- python311Packages.nameko
- python311Packages.streamz
- python312Packages.celery
- python312Packages.celery-redbeat
- python312Packages.celery-singleton
- python312Packages.confluent-kafka <https://gist.github.com/natsukium/ee4049b854b53b18cc7f0246f1467171>
- python312Packages.dissect-cobaltstrike <https://gist.github.com/natsukium/60a8a915041c1c06c27951384d196ab1>
- python312Packages.django-celery-beat
- python312Packages.django-celery-email
- python312Packages.django-celery-results
- python312Packages.django-google-analytics-app
- python312Packages.django-health-check
- python312Packages.django-raster
- python312Packages.djmail
- python312Packages.dvc-gdrive
- python312Packages.dvc-hdfs
- python312Packages.dvc-task
- python312Packages.dvclive
- python312Packages.flower
- python312Packages.kombu
- python312Packages.nameko
- python312Packages.streamz
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht

  16 packages built successfully:

- acquire (python312Packages.acquire)
- python311Packages.acquire
- python311Packages.cohere
- python311Packages.dissect
- python311Packages.dissect-target
- python311Packages.fastavro
- python311Packages.flow-record
- python311Packages.hdfs
- python311Packages.llmx
- python312Packages.cohere
- python312Packages.dissect
- python312Packages.dissect-target
- python312Packages.fastavro
- python312Packages.flow-record
- python312Packages.hdfs
- python312Packages.llmx
