From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxqt.{qtermwidget;qterminal}: 2.0.0 -> 2.0.1
Date: Sat, 29 Jun 2024 13:07:48 +0000
Message-ID: <323139.c2198171610@nixpkgs.nixlore.dev>
In-Reply-To: <323139@nixpkgs.nixlore.dev>
References: <323139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323139#issuecomment-2198171610
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 323139` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- CuboCore.coreterminal

  2 packages built:

- lxqt.qterminal
- lxqt.qtermwidget
```
error: builder for '/nix/store/5qfiyxhrq1iwnbhcr0vhfpam816vx6h2-coreterminal-4.5.0.drv' failed with exit code 1;
       last 10 log lines:
       >     qtermwidget5Config.cmake
       >     qtermwidget5-config.cmake
       >
       >   Add the installation prefix of "qtermwidget5" to CMAKE_PREFIX_PATH or set
       >   "qtermwidget5_DIR" to a directory containing one of the above files.  If
       >   "qtermwidget5" provides a separate development package or SDK, be sure it
       >   has been installed.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/5qfiyxhrq1iwnbhcr0vhfpam816vx6h2-coreterminal-4.5.0.drv'.
```
