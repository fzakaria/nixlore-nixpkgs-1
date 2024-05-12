From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Migrate packages from nosetests
Date: Sun, 12 May 2024 15:20:07 +0000
Message-ID: <311056.c2106288325@nixpkgs.nixlore.dev>
In-Reply-To: <311056@nixpkgs.nixlore.dev>
References: <311056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311056#issuecomment-2106288325
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 311056` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- irrd
- irrd.dist

  18 packages failed to build:

- python311Packages.orange-canvas-core
- python311Packages.orange-canvas-core.dist
- python311Packages.orange-widget-base
- python311Packages.orange-widget-base.dist
- python311Packages.orange3
- python311Packages.orange3.dist
- python311Packages.pytest-postgresql
- python311Packages.pytest-postgresql.dist
- python312Packages.bugwarrior
- python312Packages.bugwarrior.dist
- python312Packages.orange-canvas-core
- python312Packages.orange-canvas-core.dist
- python312Packages.orange-widget-base
- python312Packages.orange-widget-base.dist
- python312Packages.pytest-postgresql
- python312Packages.pytest-postgresql.dist
- python312Packages.salmon-mail
- python312Packages.salmon-mail.dist

  77 packages built:

- ansible-navigator (python311Packages.ansible-navigator)
- ansible-navigator.dist (python311Packages.ansible-navigator.dist)
- botamusique
- deja-dup
- duplicity
- duplicity.dist
- duply
- esphome
- esphome.dist
- evdevremapkeys
- evdevremapkeys.dist
- hddfancontrol
- hddfancontrol.dist
- keepkey-agent (python311Packages.keepkey-agent)
- keepkey-agent.dist (python311Packages.keepkey-agent.dist)
- ledger-agent (python311Packages.ledger-agent)
- ledger-agent.dist (python311Packages.ledger-agent.dist)
- luigi
- luigi.dist
- onlykey-agent
- onlykey-agent.dist
- platformio
- platformio-core
- platformio-core.dist
- platformio-core.udev
- pyrosimple
- pyrosimple.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist
- python311Packages.bugwarrior
- python311Packages.bugwarrior.dist
- python311Packages.hid
- python311Packages.hid.dist
- python311Packages.libagent
- python311Packages.libagent.dist
- python311Packages.lockfile
- python311Packages.lockfile.dist
- python311Packages.mirakuru
- python311Packages.mirakuru.dist
- python311Packages.opuslib
- python311Packages.opuslib.dist
- python311Packages.pymumble
- python311Packages.pymumble.dist
- python311Packages.python-daemon
- python311Packages.python-daemon.dist
- python311Packages.python-fedora
- python311Packages.python-fedora.dist
- python311Packages.salmon-mail
- python311Packages.salmon-mail.dist
- trezor-agent (python311Packages.trezor-agent)
- trezor-agent.dist (python311Packages.trezor-agent.dist)
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.hid
- python312Packages.hid.dist
- python312Packages.keepkey-agent
- python312Packages.keepkey-agent.dist
- python312Packages.ledger-agent
- python312Packages.ledger-agent.dist
- python312Packages.libagent
- python312Packages.libagent.dist
- python312Packages.lockfile
- python312Packages.lockfile.dist
- python312Packages.mirakuru
- python312Packages.mirakuru.dist
- python312Packages.opuslib
- python312Packages.opuslib.dist
- python312Packages.pymumble
- python312Packages.pymumble.dist
- python312Packages.python-daemon
- python312Packages.python-daemon.dist
- python312Packages.trezor-agent
- python312Packages.trezor-agent.dist
- qmk
- qmk.dist
