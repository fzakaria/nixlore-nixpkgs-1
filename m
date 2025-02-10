From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webpack-cli: 5.1.4 -> 6.0.1
Date: Mon, 10 Feb 2025 19:00:51 +0000
Message-ID: <379373.c2648965892@nixpkgs.nixlore.dev>
In-Reply-To: <379373@nixpkgs.nixlore.dev>
References: <379373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379373#issuecomment-2648965892
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it's looking better now, but it failed to build
```(bash)
warning: ignoring the client-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
error: builder for '/nix/store/ypj8wd1k4886vs4p4wq6h2wamssh8c6w-webpack-cli-6.0.1.drv' failed with exit code 1;
       last 25 log lines:
       > shrinking RPATHs of ELF executables and libraries in /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1
       > shrinking /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@parcel/watcher-linux-arm64-glibc/watcher.node
       > shrinking /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@parcel/watcher-linux-x64-musl/watcher.node
       > shrinking /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@parcel/watcher-linux-arm64-musl/watcher.node
       > shrinking /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@parcel/watcher-linux-x64-glibc/watcher.node
       > shrinking /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@parcel/watcher-android-arm64/watcher.node
       > shrinking /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@parcel/watcher-linux-arm-glibc/watcher.node
       > shrinking /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@parcel/watcher-freebsd-x64/watcher.node
       > shrinking /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@nx/nx-freebsd-x64/nx.freebsd-x64.node
       > shrinking /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@nx/nx-linux-x64-gnu/nx.linux-x64-gnu.node
       > shrinking /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@nx/nx-linux-arm-gnueabihf/nx.linux-arm-gnueabihf.node
       > shrinking /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@nx/nx-linux-arm64-musl/nx.linux-arm64-musl.node
       > shrinking /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@nx/nx-linux-arm64-gnu/nx.linux-arm64-gnu.node
       > shrinking /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@nx/nx-linux-x64-musl/nx.linux-x64-musl.node
       > checking for references to /build/ in /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1...
       > patching script interpreter paths in /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1
       > stripping (with command strip and flags -S -p) in  /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/bin
       > ERROR: noBrokenSymlinks: the symlink /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@webpack-cli/configtest points to a missing target /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/packages/configtest
       > ERROR: noBrokenSymlinks: the symlink /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@webpack-cli/serve points to a missing target /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/packages/serve
       > ERROR: noBrokenSymlinks: the symlink /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/@webpack-cli/info points to a missing target /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/packages/info
       > ERROR: noBrokenSymlinks: the symlink /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/.bin/webpack points to a missing target /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack/bin/webpack.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/.bin/import-local-fixture points to a missing target /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/import-local/fixtures/cli.js
       > ERROR: noBrokenSymlinks: the symlink /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/create-new-webpack-app points to a missing target /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/packages/create-webpack-app
       > ERROR: noBrokenSymlinks: the symlink /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/node_modules/webpack-cli points to a missing target /nix/store/lvxbwhp607b8fj8j6pqic90lxjpgk2m1-webpack-cli-6.0.1/lib/node_modules/webpack-cli/packages/webpack-cli
       > ERROR: noBrokenSymlinks: found 7 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/ypj8wd1k4886vs4p4wq6h2wamssh8c6w-webpack-cli-6.0.1.drv'.
```
this might be linked to this PR #370750 as a workaround the hook could be disabled afaik
