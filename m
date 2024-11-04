From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.cached-property: 1.5.2 -> 2.0.1
Date: Mon, 04 Nov 2024 14:51:36 +0000
Message-ID: <353650.c2454920587@nixpkgs.nixlore.dev>
In-Reply-To: <353650@nixpkgs.nixlore.dev>
References: <353650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353650#issuecomment-2454920587
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 353650` at dea67ca8 run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  :fast_forward: 9 packages marked as broken and skipped:

- open-webui
- python311Packages.gftools
- python311Packages.notobuilder
- python311Packages.py-eth-sig-utils
- python311Packages.pyhanko
- python311Packages.xhtml2pdf
- python312Packages.gftools
- python312Packages.notobuilder
- python312Packages.py-eth-sig-utils

  :x: 1 package failed to build:

- tartufo <https://gist.github.com/natsukium/33d21cf1f70952d97591a8024c6d2c56>

  :white_check_mark: 62 packages built:

- checkov
- dvc (python312Packages.dvc)
- dvc-with-remotes
- esphome
- esptool
- gitfs
- gitless
- gixy
- igvm-tooling
- markdown-anki-decks
- mercurialFull
- powerline (python312Packages.powerline)
- python311Packages.aioasuswrt
- python311Packages.asyncssh
- python311Packages.cached-property
- python311Packages.certomancer
- python311Packages.cloudsplaining
- python311Packages.devito
- python311Packages.dvc
- python311Packages.dvc-gdrive
- python311Packages.dvc-hdfs
- python311Packages.dvc-ssh
- python311Packages.dvclive
- python311Packages.exchangelib
- python311Packages.genanki
- python311Packages.git-annex-adapter
- python311Packages.gto
- python311Packages.lxmf
- python311Packages.nomadnet
- python311Packages.powerline
- python311Packages.py-ecc
- python311Packages.pygit2
- python311Packages.python-pkcs11
- python311Packages.rns
- python311Packages.scmrepo
- python311Packages.sshfs
- python312Packages.aioasuswrt
- python312Packages.asyncssh
- python312Packages.cached-property
- python312Packages.cloudsplaining
- python312Packages.devito
- python312Packages.dvc-gdrive
- python312Packages.dvc-hdfs
- python312Packages.dvc-ssh
- python312Packages.dvclive
- python312Packages.exchangelib
- python312Packages.genanki
- python312Packages.git-annex-adapter
- python312Packages.gto
- python312Packages.lxmf
- python312Packages.nomadnet
- python312Packages.py-ecc
- python312Packages.pygit2
- python312Packages.python-pkcs11
- python312Packages.rns
- python312Packages.scmrepo
- python312Packages.sshfs
- sourcehut.gitsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sqlfluff
- turtle

--------

Result of `nixpkgs-review pr 353650` at dea67ca8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  :fast_forward: 2 packages marked as broken and skipped:

- python311Packages.py-eth-sig-utils
- python312Packages.py-eth-sig-utils

  :x: 1 package failed to build:

- tartufo <https://gist.github.com/natsukium/7dd831a223e2ee4e6e0e584d35d90910>

  :white_check_mark: 84 packages built:

- apkg
- charmcraft
- checkov
- dvc (python312Packages.dvc)
- dvc-with-remotes
- esphome
- esptool
- gallia
- git-annex-metadata-gui
- gitfs
- gitless
- gixy
- home-assistant-component-tests.asuswrt
- igvm-tooling
- markdown-anki-decks
- mercurialFull
- open-webui
- powerline (python312Packages.powerline)
- python311Packages.aioasuswrt
- python311Packages.asyncssh
- python311Packages.cached-property
- python311Packages.certomancer
- python311Packages.cloudsplaining
- python311Packages.craft-application
- python311Packages.devito
- python311Packages.dvc
- python311Packages.dvc-gdrive
- python311Packages.dvc-hdfs
- python311Packages.dvc-ssh
- python311Packages.dvclive
- python311Packages.exchangelib
- python311Packages.genanki
- python311Packages.gftools
- python311Packages.git-annex-adapter
- python311Packages.gto
- python311Packages.lxmf
- python311Packages.mmcv
- python311Packages.mmengine
- python311Packages.nomadnet
- python311Packages.notobuilder
- python311Packages.powerline
- python311Packages.py-ecc
- python311Packages.pygit2
- python311Packages.pyhanko
- python311Packages.python-pkcs11
- python311Packages.rns
- python311Packages.scmrepo
- python311Packages.spyder
- python311Packages.sshfs
- python311Packages.xhtml2pdf
- python312Packages.aioasuswrt
- python312Packages.asyncssh
- python312Packages.cached-property
- python312Packages.cloudsplaining
- python312Packages.craft-application
- python312Packages.devito
- python312Packages.dvc-gdrive
- python312Packages.dvc-hdfs
- python312Packages.dvc-ssh
- python312Packages.dvclive
- python312Packages.exchangelib
- python312Packages.genanki
- python312Packages.gftools
- python312Packages.git-annex-adapter
- python312Packages.gto
- python312Packages.lxmf
- python312Packages.mmcv
- python312Packages.mmengine
- python312Packages.nomadnet
- python312Packages.notobuilder
- python312Packages.py-ecc
- python312Packages.pygit2
- python312Packages.python-pkcs11
- python312Packages.rns
- python312Packages.scmrepo
- spyder (python312Packages.spyder)
- python312Packages.sshfs
- rockcraft
- snapcraft
- sourcehut.gitsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sqlfluff
- turtle
