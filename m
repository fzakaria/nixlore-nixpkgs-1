From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.confluent-kafka: build with pypaBuildHook
Date: Sat, 21 Sep 2024 06:34:23 +0000
Message-ID: <342984.c2365028069@nixpkgs.nixlore.dev>
In-Reply-To: <342984@nixpkgs.nixlore.dev>
References: <342984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342984#issuecomment-2365028069
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 342984` at ef0ce32f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  60 packages built successfully:

- authentik
- dvc (python312Packages.dvc)
- dvc-with-remotes
- paperless-ngx
- pretalx
- pretalx.static
- pretix
- python311Packages.bytewax
- python311Packages.celery
- python311Packages.celery-redbeat
- python311Packages.celery-singleton
- python311Packages.confluent-kafka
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
- python312Packages.bytewax
- python312Packages.celery
- python312Packages.celery-redbeat
- python312Packages.celery-singleton
- python312Packages.confluent-kafka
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
- weblate
- weblate.static

--------

Result of `nixpkgs-review pr 342984` at ef0ce32f run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python311Packages.bytewax
- python312Packages.bytewax

  52 packages failed to build:

- dvc (python312Packages.dvc)
- dvc-with-remotes
- paperless-ngx
- python311Packages.celery
- python311Packages.celery-redbeat
- python311Packages.celery-singleton
- python311Packages.confluent-kafka <https://gist.github.com/natsukium/75ef76c6ed068dffbf6589e72006ce1d>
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
- python312Packages.confluent-kafka <https://gist.github.com/natsukium/c61172bc3213520fe472a5289d932560>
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

--------

Result of `nixpkgs-review pr 342984` at ef0ce32f run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  :fast_forward: 3 packages marked as broken and skipped:

- baserow
- python311Packages.bytewax
- python312Packages.bytewax

  :x: 52 packages failed to build:

- dvc (python312Packages.dvc)
- dvc-with-remotes
- paperless-ngx
- python311Packages.celery
- python311Packages.celery-redbeat
- python311Packages.celery-singleton
- python311Packages.confluent-kafka <https://gist.github.com/natsukium/4d64e3a07ffee6b83c9686e0bcfed43d>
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
- python312Packages.confluent-kafka <https://gist.github.com/natsukium/304ec88830c85134e4fb66dbd08b1cc8>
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
