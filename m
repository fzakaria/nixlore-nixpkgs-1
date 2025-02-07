From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] basedpyright: 1.23.1 -> 1.26.0; add misilelab to maintainers
Date: Fri, 07 Feb 2025 18:50:27 +0000
Message-ID: <371176.c2643727656@nixpkgs.nixlore.dev>
In-Reply-To: <371176@nixpkgs.nixlore.dev>
References: <371176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371176#issuecomment-2643727656
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> Running phase: fixupPhase
> @nix { "action": "setPhase", "phase": "fixupPhase" }
> shrinking RPATHs of ELF executables and libraries in /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0
> checking for references to /build/ in /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0...
> patching script interpreter paths in /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0
> /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
> /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/langserver.index.js: interpreter directive changed from "#!/usr/bin/env node" to "/nix/store/i1jdnip70qb7yh4krlzsgyxs0zdvw7xv-nodejs-22.13.1/bin/node"
> ERROR: noBrokenSymlinks: the symlink /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/node_modules/pyright-internal points to a missing target /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/packages/pyright-internal
> ERROR: noBrokenSymlinks: the symlink /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/node_modules/browser-basedpyright points to a missing target /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/packages/browser-pyright
> ERROR: noBrokenSymlinks: the symlink /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/node_modules/basedpyright points to a missing target /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/packages/pyright
> ERROR: noBrokenSymlinks: the symlink /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/node_modules/vscode-pyright points to a missing target /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/packages/vscode-pyright
> ERROR: noBrokenSymlinks: the symlink /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/node_modules/.bin/basedpyright points to a missing target /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/node_modules/basedpyright/index.js
> ERROR: noBrokenSymlinks: the symlink /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/node_modules/.bin/pyright points to a missing target /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/node_modules/basedpyright/index.js
> ERROR: noBrokenSymlinks: the symlink /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/node_modules/.bin/basedpyright-langserver points to a missing target /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/node_modules/basedpyright/langserver.index.js
> ERROR: noBrokenSymlinks: the symlink /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/node_modules/.bin/pyright-langserver points to a missing target /nix/store/jy9m3z72nzbdwcgfn7kmba9qlkb1l5m8-basedpyright-1.26.0/lib/node_modules/pyright-root/node_modules/basedpyright/langserver.index.js
> ERROR: noBrokenSymlinks: found 8 dangling symlinks and 0 reflexive symlinks
> ```
> 
> This is surely a new safety mechanism.

#380079
