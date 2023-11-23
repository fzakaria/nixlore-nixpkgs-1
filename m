From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.sentry-sdk: 1.35.0 -> 1.36.0
Date: Thu, 23 Nov 2023 05:59:48 +0000
Message-ID: <269133.c1823854677@nixpkgs.nixlore.dev>
In-Reply-To: <269133@nixpkgs.nixlore.dev>
References: <269133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269133#issuecomment-1823854677
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 269133` at 5328201c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- netbox_3_5

  51 packages built successfully:

- alerta-server
- cura
- gns3-gui
- gns3-server
- home-assistant-component-tests.sentry
- ledfx
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-unwrapped
- moodle-dl
- mozphab
- netbox (netbox_3_6)
- notus-scanner (python311Packages.notus-scanner)
- octoprint
- openai-full
- ospd-openvas
- peering-manager
- python310Packages.dalle-mini
- python310Packages.django-rq
- python310Packages.fastai
- python310Packages.k-diffusion
- python310Packages.notus-scanner
- python310Packages.sentry-sdk
- python310Packages.skrl
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-lookups-data
- python310Packages.spacy-transformers
- python310Packages.textacy
- python310Packages.textnets
- python310Packages.wagtail-localize
- python310Packages.wandb
- python311Packages.dalle-mini
- python311Packages.django-rq
- python311Packages.fastai
- python311Packages.k-diffusion
- python311Packages.sentry-sdk
- python311Packages.skrl
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- python311Packages.textacy
- python311Packages.textnets
- python311Packages.wagtail-localize
- python311Packages.wandb
- skytemple
- tts

--------

Result of `nixpkgs-review pr 269133` at 5328201c run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- ledfx
- mozphab
- netbox_3_5
- skytemple
- tts

  14 packages failed to build:

- moodle-dl
- openai-full
- ospd-openvas <https://gist.github.com/natsukium/2b489c41522f8a969abdb8a5dfe95a7a>
- python310Packages.fastai
- python310Packages.k-diffusion
- python310Packages.spacy
- python310Packages.spacy-loggers
- python310Packages.spacy-lookups-data
- python310Packages.spacy-transformers
- python310Packages.textacy
- python310Packages.textnets
- python310Packages.wandb <https://gist.github.com/natsukium/b278fbfe0d5005cd963c360afc76245b>
- python311Packages.k-diffusion
- python311Packages.textnets <https://gist.github.com/natsukium/863ee8a821584405fe69fa45314b96c1>

  18 packages built successfully:

- alerta-server
- netbox (netbox_3_6)
- notus-scanner (python311Packages.notus-scanner)
- octoprint
- python310Packages.django-rq
- python310Packages.notus-scanner
- python310Packages.sentry-sdk
- python310Packages.wagtail-localize
- python311Packages.django-rq
- python311Packages.fastai
- python311Packages.sentry-sdk
- python311Packages.spacy
- python311Packages.spacy-loggers
- python311Packages.spacy-lookups-data
- python311Packages.spacy-transformers
- python311Packages.textacy
- python311Packages.wagtail-localize
- python311Packages.wandb
