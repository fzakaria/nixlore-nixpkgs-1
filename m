From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AMB-plugins: rename to amb-plugins & refactor
Date: Wed, 02 Oct 2024 23:03:11 +0000
Message-ID: <320360.c2389916164@nixpkgs.nixlore.dev>
In-Reply-To: <320360@nixpkgs.nixlore.dev>
References: <320360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320360#issuecomment-2389916164
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build for me:
```
amb-plugins> Running phase: unpackPhase
amb-plugins> unpacking source archive /nix/store/l1kmz212j6db9ak4300cqcjs17bx682y-AMB-plugins-0.8.1.tar.bz2
amb-plugins> source root is AMB-plugins-0.8.1
amb-plugins> setting SOURCE_DATE_EPOCH to timestamp 1289774802 of file AMB-plugins-0.8.1/virtmic.h
amb-plugins> Running phase: patchPhase
amb-plugins> substituteStream() in derivation amb-plugins-0.8.1: ERROR: Invalid command line argument: --repalce-fail
error: build of '/nix/store/yqa1w813jx1mhc72idmis0zz5cq93mmb-amb-plugins-0.8.1.drv' on 'ssh://nixBuild@builder' failed: builder for '/nix/store/yqa1w813jx1mhc72idmis0zz5cq93mmb-amb-plugins-0.8.1.drv' failed with exit code 1;
       last 6 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/l1kmz212j6db9ak4300cqcjs17bx682y-AMB-plugins-0.8.1.tar.bz2
       > source root is AMB-plugins-0.8.1
       > setting SOURCE_DATE_EPOCH to timestamp 1289774802 of file AMB-plugins-0.8.1/virtmic.h
       > Running phase: patchPhase
       > substituteStream() in derivation amb-plugins-0.8.1: ERROR: Invalid command line argument: --repalce-fail
       For full logs, run 'nix-store -l /nix/store/yqa1w813jx1mhc72idmis0zz5cq93mmb-amb-plugins-0.8.1.drv'.
error: builder for '/nix/store/yqa1w813jx1mhc72idmis0zz5cq93mmb-amb-plugins-0.8.1.drv' failed with exit code 1;
       last 6 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/l1kmz212j6db9ak4300cqcjs17bx682y-AMB-plugins-0.8.1.tar.bz2
       > source root is AMB-plugins-0.8.1
       > setting SOURCE_DATE_EPOCH to timestamp 1289774802 of file AMB-plugins-0.8.1/virtmic.h
       > Running phase: patchPhase
       > substituteStream() in derivation amb-plugins-0.8.1: ERROR: Invalid command line argument: --repalce-fail
       For full logs, run 'nix log /nix/store/yqa1w813jx1mhc72idmis0zz5cq93mmb-amb-plugins-0.8.1.drv'.
error: 1 dependencies of derivation '/nix/store/25hx8p9nd0wiswyhxqhphfj23vqnb9qv-review-shell.drv' failed to build
┏━ 2 Errors:
┃ error: builder for '/nix/store/yqa1w813jx1mhc72idmis0zz5cq93mmb-amb-plugins-0.8.1.drv' failed with exit code 1;
┃        last 6 log lines:
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/l1kmz212j6db9ak4300cqcjs17bx682y-AMB-plugins-0.8.1.tar.bz2
┃        > source root is AMB-plugins-0.8.1
┃        > setting SOURCE_DATE_EPOCH to timestamp 1289774802 of file AMB-plugins-0.8.1/virtmic.h
┃        > Running phase: patchPhase
┃        > substituteStream() in derivation amb-plugins-0.8.1: ERROR: Invalid command line argument: --repalce-fail
┃        For full logs, run 'nix log /nix/store/yqa1w813jx1mhc72idmis0zz5cq93mmb-amb-plugins-0.8.1.drv'.
┃ error: build of '/nix/store/yqa1w813jx1mhc72idmis0zz5cq93mmb-amb-plugins-0.8.1.drv' on 'ssh://nixBuild@builder' failed: builder for '/nix/store/yqa1w813jx1mhc72idmis0zz5cq93mmb-amb-plugins-0.8.1.drv' failed with exit code …
┃        last 6 log lines:
┃        > Running phase: unpackPhase
┃        > unpacking source archive /nix/store/l1kmz212j6db9ak4300cqcjs17bx682y-AMB-plugins-0.8.1.tar.bz2
┃        > source root is AMB-plugins-0.8.1
┃        > setting SOURCE_DATE_EPOCH to timestamp 1289774802 of file AMB-plugins-0.8.1/virtmic.h
┃        > Running phase: patchPhase
┃        > substituteStream() in derivation amb-plugins-0.8.1: ERROR: Invalid command line argument: --repalce-fail
```
