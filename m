From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.lockfile: Remove usage of nose; modernize
Date: Sun, 22 Sep 2024 20:13:51 +0000
Message-ID: <343765.c2366947426@nixpkgs.nixlore.dev>
In-Reply-To: <343765@nixpkgs.nixlore.dev>
References: <343765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343765#issuecomment-2366947426
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 343765` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist

  82 packages built:

- ansible-navigator
- ansible-navigator.dist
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
- irrd
- irrd.dist
- keepkey-agent (python312Packages.keepkey-agent)
- keepkey-agent.dist (python312Packages.keepkey-agent.dist)
- ledger-agent (python312Packages.ledger-agent)
- ledger-agent.dist (python312Packages.ledger-agent.dist)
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
- python311Packages.bugwarrior
- python311Packages.bugwarrior.dist
- python311Packages.keepkey-agent
- python311Packages.keepkey-agent.dist
- python311Packages.ledger-agent
- python311Packages.ledger-agent.dist
- python311Packages.libagent
- python311Packages.libagent.dist
- python311Packages.lockfile
- python311Packages.lockfile.dist
- python311Packages.mirakuru
- python311Packages.mirakuru.dist
- python311Packages.orange-canvas-core
- python311Packages.orange-canvas-core.dist
- python311Packages.orange-widget-base
- python311Packages.orange-widget-base.dist
- python311Packages.orange3
- python311Packages.orange3.dist
- python311Packages.pytest-postgresql
- python311Packages.pytest-postgresql.dist
- python311Packages.python-daemon
- python311Packages.python-daemon.dist
- python311Packages.python-fedora
- python311Packages.python-fedora.dist
- python311Packages.salmon-mail
- python311Packages.salmon-mail.dist
- python311Packages.trezor-agent
- python311Packages.trezor-agent.dist
- python312Packages.ansible-kernel
- python312Packages.ansible-kernel.dist
- python312Packages.ansible-runner
- python312Packages.ansible-runner.dist
- python312Packages.libagent
- python312Packages.libagent.dist
- python312Packages.lockfile
- python312Packages.lockfile.dist
- python312Packages.mirakuru
- python312Packages.mirakuru.dist
- python312Packages.orange-canvas-core
- python312Packages.orange-canvas-core.dist
- python312Packages.orange-widget-base
- python312Packages.orange-widget-base.dist
- python312Packages.orange3
- python312Packages.orange3.dist
- python312Packages.pytest-postgresql
- python312Packages.pytest-postgresql.dist
- python312Packages.python-daemon
- python312Packages.python-daemon.dist
- python312Packages.python-fedora
- python312Packages.python-fedora.dist
- python312Packages.salmon-mail
- python312Packages.salmon-mail.dist
- trezor-agent (python312Packages.trezor-agent)
- trezor-agent.dist (python312Packages.trezor-agent.dist)

I’m baffled by the regression, but it seems real at first glance.
