From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.nose2: 0.13.0 -> 0.14.0
Date: Mon, 13 Nov 2023 16:02:51 +0000
Message-ID: <267137.c1808456419@nixpkgs.nixlore.dev>
In-Reply-To: <267137@nixpkgs.nixlore.dev>
References: <267137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267137#issuecomment-1808456419
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`python311Packages.duo-client` is already broken on master. https://hydra.nixos.org/build/238947796

Result of `nixpkgs-review pr 267137` at e16ad523 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- aw-watcher-afk
- dvc-with-remotes
- mailman
- mailman-hyperkitty
- qmk
- whisper-ctranslate2

  2 packages failed to build:

- python310Packages.duo-client <https://gist.github.com/natsukium/6c1e43232a9ad186d292483b6ad321f5>
- python311Packages.duo-client <https://gist.github.com/natsukium/8ca1e1339e2f083b95ba16e3378879c8>

  26 packages built successfully:

- aw-watcher-window
- checkov
- dvc (python311Packages.dvc)
- python310Packages.aw-client
- python310Packages.dataclass-factory
- python310Packages.dpath
- python310Packages.dvc
- python310Packages.dvclive
- python310Packages.flufl_bounce
- python310Packages.milc
- python310Packages.nose2
- python310Packages.persist-queue
- python310Packages.shazamio
- python310Packages.yte
- python311Packages.aw-client
- python311Packages.dataclass-factory
- python311Packages.dpath
- python311Packages.dvclive
- python311Packages.flufl_bounce
- python311Packages.milc
- python311Packages.nose2
- python311Packages.persist-queue
- python311Packages.shazamio
- python311Packages.yte
- shaq
- snakemake

--------

Result of `nixpkgs-review pr 267137` at e16ad523 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python310Packages.duo-client <https://gist.github.com/natsukium/77a75a7f180fadca5a37227ccd7ab769>
- python311Packages.duo-client <https://gist.github.com/natsukium/623e7d2a9136a0fdf542c7d74a8a8e17>

  41 packages built successfully:

- activitywatch
- aw-watcher-afk
- aw-watcher-window
- checkov
- dvc (python311Packages.dvc)
- dvc-with-remotes
- gnomeExtensions.freon
- google-guest-agent
- google-guest-configs
- lutris
- lutris-free
- lutris-unwrapped
- mailman
- mailman-hyperkitty
- nvme-cli
- nvmet-cli
- python310Packages.aw-client
- python310Packages.dataclass-factory
- python310Packages.dpath
- python310Packages.dvc
- python310Packages.dvclive
- python310Packages.flufl_bounce
- python310Packages.milc
- python310Packages.nose2
- python310Packages.persist-queue
- python310Packages.shazamio
- python310Packages.yte
- python311Packages.aw-client
- python311Packages.dataclass-factory
- python311Packages.dpath
- python311Packages.dvclive
- python311Packages.flufl_bounce
- python311Packages.milc
- python311Packages.nose2
- python311Packages.persist-queue
- python311Packages.shazamio
- python311Packages.yte
- qmk
- shaq
- snakemake
- whisper-ctranslate2
