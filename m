From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lanraragi: 0.9.0 -> 0.9.10
Date: Fri, 28 Jun 2024 11:54:31 +0000
Message-ID: <323122.c2196740031@nixpkgs.nixlore.dev>
In-Reply-To: <323122@nixpkgs.nixlore.dev>
References: <323122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323122#issuecomment-2196740031
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `YAML::PP` update triggered most of the rebuilds.

Result of `nixpkgs-review pr 323122` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  115 packages built:

- autotiling
- autotiling.dist
- flashfocus
- flashfocus.dist
- freecell-solver
- freecell-solver.dev
- freecell-solver.doc
- freecell-solver.man
- i3
- i3-balance-workspace
- i3-balance-workspace.dist
- i3-layout-manager
- i3-resurrect
- i3-resurrect.dist
- i3-rounded
- i3-rounded.debug
- i3-swallow
- i3-swallow.dist
- i3-wk-switch
- i3.debug
- i3a
- i3a.dist
- i3altlayout
- i3altlayout.dist
- kdePackages.kpat
- kdePackages.kpat.debug
- kdePackages.kpat.dev
- kdePackages.kpat.devtools
- kitti3
- kitti3.dist
- lanraragi
- libsForQt5.kpat
- nwg-displays
- nwg-displays.dist
- nwg-panel
- nwg-panel.dist
- nwg-wrapper
- nwg-wrapper.dist
- perl536Packages.Appcpm
- perl536Packages.Appcpm.devdoc
- perl536Packages.IOSocketSocks
- perl536Packages.IOSocketSocks.devdoc
- perl536Packages.InlineC
- perl536Packages.InlineC.devdoc
- perl536Packages.Minion
- perl536Packages.Minion.devdoc
- perl536Packages.MinionBackendRedis
- perl536Packages.MinionBackendRedis.devdoc
- perl536Packages.MinionBackendSQLite
- perl536Packages.MinionBackendSQLite.devdoc
- perl536Packages.MinionBackendmysql
- perl536Packages.MinionBackendmysql.devdoc
- perl536Packages.Modulecpmfile
- perl536Packages.Modulecpmfile.devdoc
- perl536Packages.PDL
- perl536Packages.PDL.devdoc
- perl536Packages.Pegex
- perl536Packages.Pegex.devdoc
- perl536Packages.Swim
- perl536Packages.Swim.devdoc
- perl536Packages.TaskFreecellSolverTesting
- perl536Packages.TaskFreecellSolverTesting.devdoc
- perl536Packages.X11IdleTime
- perl536Packages.X11IdleTime.devdoc
- perl536Packages.XXX
- perl536Packages.XXX.devdoc
- perl536Packages.YAMLPP
- perl536Packages.YAMLPP.devdoc
- perl538Packages.Appcpm
- perl538Packages.Appcpm.devdoc
- perl538Packages.IOSocketSocks
- perl538Packages.IOSocketSocks.devdoc
- perl538Packages.InlineC
- perl538Packages.InlineC.devdoc
- perl538Packages.Minion
- perl538Packages.Minion.devdoc
- perl538Packages.MinionBackendRedis
- perl538Packages.MinionBackendRedis.devdoc
- perl538Packages.MinionBackendSQLite
- perl538Packages.MinionBackendSQLite.devdoc
- perl538Packages.MinionBackendmysql
- perl538Packages.MinionBackendmysql.devdoc
- perl538Packages.Modulecpmfile
- perl538Packages.Modulecpmfile.devdoc
- perl538Packages.PDL
- perl538Packages.PDL.devdoc
- perl538Packages.Pegex
- perl538Packages.Pegex.devdoc
- perl538Packages.Swim
- perl538Packages.Swim.devdoc
- perl538Packages.TaskFreecellSolverTesting
- perl538Packages.TaskFreecellSolverTesting.devdoc
- perl538Packages.X11IdleTime
- perl538Packages.X11IdleTime.devdoc
- perl538Packages.XXX
- perl538Packages.XXX.devdoc
- perl538Packages.YAMLPP
- perl538Packages.YAMLPP.devdoc
- polybarFull
- powerline (python311Packages.powerline)
- powerline.dist (python311Packages.powerline.dist)
- public-inbox
- public-inbox.devdoc
- public-inbox.sa_config
- pysolfc
- pysolfc.dist
- python311Packages.i3ipc
- python311Packages.i3ipc.dist
- python311Packages.py3status
- python311Packages.py3status.dist
- raiseorlaunch
- raiseorlaunch.dist
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- xkb-switch-i3
