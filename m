From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] esphome: 2023.10.6 -> 2023.11.0
Date: Wed, 15 Nov 2023 15:04:58 +0000
Message-ID: <267673.c1812706407@nixpkgs.nixlore.dev>
In-Reply-To: <267673@nixpkgs.nixlore.dev>
References: <267673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267673#issuecomment-1812706407
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failures are already on the target branch.

Result of `nixpkgs-review pr 267673` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- cwltool
- cwltool.dist

  4 packages failed to build:

- apache-airflow
- apache-airflow.dist
- pubs
- pubs.dist

  187 packages built:

- azure-cli
- azure-cli.dist
- backblaze-b2
- backblaze-b2.dist
- barman
- barman.dist
- bitbake-language-server
- bitbake-language-server.dist
- checkov
- checkov.dist
- clickable
- clickable.dist
- cloud-custodian
- cloud-custodian.dist
- cmake-language-server
- cmake-language-server.dist
- commitizen
- commitizen.dist
- dart-sass
- datalad
- datalad.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- discourse
- discourseAllPlugins
- domine
- dvc-with-remotes
- dvc-with-remotes.dist
- esphome
- esphome.dist
- expidus.file-manager
- firmware-updater
- fluffychat
- gallia
- gallia.dist
- git-aggregator
- git-aggregator.dist
- gitless
- gitless.dist
- home-assistant-component-tests.airthings_ble
- home-assistant-component-tests.aranet
- home-assistant-component-tests.bluemaestro
- home-assistant-component-tests.bluetooth_adapters
- home-assistant-component-tests.bluetooth_le_tracker
- home-assistant-component-tests.bthome
- home-assistant-component-tests.dormakaba_dkey
- home-assistant-component-tests.esphome
- home-assistant-component-tests.eufylife_ble
- home-assistant-component-tests.fjaraskupan
- home-assistant-component-tests.govee_ble
- home-assistant-component-tests.homekit_controller
- home-assistant-component-tests.ibeacon
- home-assistant-component-tests.inkbird
- home-assistant-component-tests.kegtron
- home-assistant-component-tests.keymitt_ble
- home-assistant-component-tests.ld2410_ble
- home-assistant-component-tests.led_ble
- home-assistant-component-tests.moat
- home-assistant-component-tests.mopeka
- home-assistant-component-tests.oralb
- home-assistant-component-tests.private_ble_device
- home-assistant-component-tests.qingping
- home-assistant-component-tests.rapt_ble
- home-assistant-component-tests.ruuvitag_ble
- home-assistant-component-tests.sensirion_ble
- home-assistant-component-tests.sensorpro
- home-assistant-component-tests.sensorpush
- home-assistant-component-tests.snooz
- home-assistant-component-tests.switchbot
- home-assistant-component-tests.thermobeacon
- home-assistant-component-tests.thermopro
- home-assistant-component-tests.tilt_ble
- home-assistant-component-tests.xiaomi_ble
- home-assistant-component-tests.yalexs_ble
- lenovo-legion
- lenovo-legion.dist
- linkchecker
- linkchecker.dist
- meraki-cli
- meraki-cli.dist
- nix-update
- nix-update.dist
- nixpkgs-review
- nixpkgs-review.dist
- nuget-to-nix
- pipx (python311Packages.pipx)
- pipx.dist (python311Packages.pipx.dist)
- protoc-gen-dart
- python310Packages.aioesphomeapi
- python310Packages.aioesphomeapi.dist
- python310Packages.amcrest
- python310Packages.amcrest.dist
- python310Packages.argcomplete
- python310Packages.argcomplete.dist
- python310Packages.censys
- python310Packages.censys.dist
- python310Packages.dvc-azure
- python310Packages.dvc-azure.dist
- python310Packages.heudiconv
- python310Packages.heudiconv.dist
- python310Packages.jedi-language-server
- python310Packages.jedi-language-server.dist
- python310Packages.knack
- python310Packages.knack.dist
- python310Packages.lsprotocol
- python310Packages.lsprotocol.dist
- python310Packages.milc
- python310Packages.milc.dist
- python310Packages.nbdev
- python310Packages.nbdev.dist
- python310Packages.nox
- python310Packages.nox.dist
- python310Packages.pipx
- python310Packages.pipx.dist
- python310Packages.pygls
- python310Packages.pygls.dist
- python310Packages.python-lsp-ruff
- python310Packages.python-lsp-ruff.dist
- python310Packages.sdkmanager
- python310Packages.sdkmanager.dist
- python310Packages.yq
- python310Packages.yq.dist
- python311Packages.aioesphomeapi
- python311Packages.aioesphomeapi.dist
- python311Packages.amcrest
- python311Packages.amcrest.dist
- python311Packages.argcomplete
- python311Packages.argcomplete.dist
- python311Packages.censys
- python311Packages.censys.dist
- python311Packages.dvc-azure
- python311Packages.dvc-azure.dist
- python311Packages.heudiconv
- python311Packages.heudiconv.dist
- python311Packages.jedi-language-server
- python311Packages.jedi-language-server.dist
- python311Packages.knack
- python311Packages.knack.dist
- python311Packages.lsprotocol
- python311Packages.lsprotocol.dist
- python311Packages.milc
- python311Packages.milc.dist
- python311Packages.nbdev
- python311Packages.nbdev.dist
- python311Packages.nox
- python311Packages.nox.dist
- python311Packages.pygls
- python311Packages.pygls.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- sdkmanager (python311Packages.sdkmanager)
- sdkmanager.dist (python311Packages.sdkmanager.dist)
- yq (python311Packages.yq)
- yq.dist (python311Packages.yq.dist)
- qmk
- qmk.dist
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- ruff-lsp
- ruff-lsp.dist
- shopware-cli
- ssh-mitm
- ssh-mitm.dist
- stubby
- stubby.man
- stubby.stubbyExampleJson
- styx
- styx.lib
- styx.themes
- theharvester
- theharvester.dist
- tockloader
- tockloader.dist
- vimPlugins.YouCompleteMe
- vscode-extensions.ms-python.python
- wlc
- wlc.dist
- ycmd
- yubioath-flutter
