From: "lviardcretat" <lviardcretat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Prisma
Date: Sat, 08 Feb 2025 18:46:02 +0000
Message-ID: <380427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380427
X-GitHub-Login: lviardcretat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Clone my repo and load the flake : https://github.com/lviardcretat/recepto

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/288023842

### Relevant log output

```console
[...]
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/bundle-size points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/bundle-size
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/pg-worker points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/pg-worker
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/adapter-d1 points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/adapter-d1
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/nextjs-monorepo-workaround-plugin points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/nextjs-monorepo-workaround-plugin
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/adapter-planetscale points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/adapter-planetscale
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/generator-helper points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/generator-helper
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/integration-tests points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/integration-tests
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/schema-files-loader points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/schema-files-loader
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/adapter-neon points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/adapter-neon
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/accelerate-contract points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/accelerate-contract
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/instrumentation points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/instrumentation
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/internals points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/internals
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/driver-adapter-utils points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/driver-adapter-utils
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/adapter-pg points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/adapter-pg
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/migrate points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/migrate
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/bundled-js-drivers points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/bundled-js-drivers
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/client points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/client
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/adapter-libsql points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/adapter-libsql
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/node_modules/@prisma/adapter-pg-worker points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/adapter-pg-worker
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/zx points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/zx@7.2.3/node_modules/zx
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@types/rimraf points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+rimraf@3.0.2/node_modules/@types/rimraf
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@types/fs-extra points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+fs-extra@9.0.13/node_modules/@types/fs-extra
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@types/node points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+node@18.19.31/node_modules/@types/node
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@types/debug points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+debug@4.1.12/node_modules/@types/debug
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@types/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+jest@29.5.14/node_modules/@types/jest
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/jest-junit points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/jest-junit@16.0.0/node_modules/jest-junit
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/strip-ansi points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/strip-ansi@6.0.1/node_modules/strip-ansi
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/dotenv points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/dotenv@16.4.7/node_modules/dotenv
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/npm-packlist points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/npm-packlist@5.1.3/node_modules/npm-packlist
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/rimraf points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/rimraf@3.0.2/node_modules/rimraf
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/get-port points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/get-port@5.1.1/node_modules/get-port
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/log-update points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/log-update@4.0.0/node_modules/log-update
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/typescript points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/typescript@5.4.5/node_modules/typescript
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/line-replace points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/line-replace@2.0.1/node_modules/line-replace
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@swc/core points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@swc+core@1.10.9/node_modules/@swc/core
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@swc/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@swc+jest@0.2.37_@swc+core@1.10.9/node_modules/@swc/jest
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/chokidar points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/chokidar@3.6.0/node_modules/chokidar
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/checkpoint-client points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/checkpoint-client@1.1.33_encoding@0.1.13/node_modules/checkpoint-client
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@antfu/ni points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@antfu+ni@0.21.12/node_modules/@antfu/ni
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/pkg-up points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/pkg-up@3.1.0/node_modules/pkg-up
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/ts-pattern points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/ts-pattern@5.6.2/node_modules/ts-pattern
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/async-listen points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/async-listen@3.0.1/node_modules/async-listen
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/resolve-pkg points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/resolve-pkg@2.0.0/node_modules/resolve-pkg
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@prisma/studio points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@prisma+studio@0.508.0/node_modules/@prisma/studio
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@prisma/mini-proxy points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@prisma+mini-proxy@0.9.5/node_modules/@prisma/mini-proxy
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@prisma/generator-helper points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/generator-helper
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@prisma/internals points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/internals
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@prisma/migrate points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/migrate
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@prisma/studio-server points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@prisma+studio-server@0.508.0_@prisma+client@packages+client_@prisma+internals@packages+internals_encoding@0.1.13/node_modules/@prisma/studio-server
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@prisma/client points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/client
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/fs-jetpack points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/fs-jetpack@5.1.0/node_modules/fs-jetpack
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/xdg-app-paths points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/xdg-app-paths@8.3.0/node_modules/xdg-app-paths
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/esbuild points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/esbuild@0.24.2/node_modules/esbuild
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/execa points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/execa@5.1.1/node_modules/execa
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/fast-glob points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/fast-glob@3.3.3/node_modules/fast-glob
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/kleur points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/kleur@4.1.5/node_modules/kleur
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/open points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/open@7.4.2/node_modules/open
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/global-dirs points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/global-dirs@4.0.0/node_modules/global-dirs
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/jest@29.7.0_@types+node@18.19.31_ts-node@10.9.2_@swc+core@1.10.9_@types+node@18.19.31_typescript@5.4.5_/node_modules/jest
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/cli/node_modules/@inquirer/prompts points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@inquirer+prompts@5.0.5/node_modules/@inquirer/prompts
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/engines/node_modules/@types/node points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+node@18.19.31/node_modules/@types/node
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/engines/node_modules/@types/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+jest@29.5.14/node_modules/@types/jest
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/engines/node_modules/typescript points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/typescript@5.4.5/node_modules/typescript
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/engines/node_modules/@swc/core points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@swc+core@1.10.9/node_modules/@swc/core
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/engines/node_modules/@swc/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@swc+jest@0.2.37_@swc+core@1.10.9/node_modules/@swc/jest
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/engines/node_modules/execa points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/execa@5.1.1/node_modules/execa
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/engines/node_modules/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/jest@29.7.0_@types+node@18.19.31_ts-node@10.9.2_@swc+core@1.10.9_@types+node@18.19.31_typescript@5.4.5_/node_modules/jest
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/@types/progress points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+progress@2.0.7/node_modules/@types/progress
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/@types/node points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+node@18.19.31/node_modules/@types/node
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/@types/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+jest@29.5.14/node_modules/@types/jest
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/strip-ansi points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/strip-ansi@6.0.1/node_modules/strip-ansi
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/tempy points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/tempy@1.0.1/node_modules/tempy
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/rimraf points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/rimraf@3.0.2/node_modules/rimraf
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/progress points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/progress@2.0.3/node_modules/progress
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/typescript points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/typescript@5.4.5/node_modules/typescript
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/@swc/core points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@swc+core@1.10.9/node_modules/@swc/core
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/@swc/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@swc+jest@0.2.37_@swc+core@1.10.9/node_modules/@swc/jest
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/p-retry points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/p-retry@4.6.2/node_modules/p-retry
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/find-cache-dir points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/find-cache-dir@5.0.0/node_modules/find-cache-dir
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/p-filter points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/p-filter@2.1.0/node_modules/p-filter
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/del points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/del@6.1.1/node_modules/del
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/timeout-signal points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/timeout-signal@2.0.0/node_modules/timeout-signal
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/https-proxy-agent points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/https-proxy-agent@7.0.6/node_modules/https-proxy-agent
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/execa points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/execa@5.1.1/node_modules/execa
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/http-proxy-agent points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/http-proxy-agent@7.0.2/node_modules/http-proxy-agent
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/hasha points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/hasha@5.2.2/node_modules/hasha
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/kleur points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/kleur@4.1.5/node_modules/kleur
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/temp-dir points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/temp-dir@2.0.0/node_modules/temp-dir
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/p-map points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/p-map@4.0.0/node_modules/p-map
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/fetch-engine/node_modules/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/jest@29.7.0_@types+node@18.19.31_ts-node@10.9.2_@swc+core@1.10.9_@types+node@18.19.31_typescript@5.4.5_/node_modules/jest
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/benchmark points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/benchmark@2.1.4/node_modules/benchmark
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/@types/node points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+node@18.19.31/node_modules/@types/node
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/@types/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+jest@29.5.14/node_modules/@types/jest
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/jest-junit points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/jest-junit@16.0.0/node_modules/jest-junit
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/strip-ansi points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/strip-ansi@6.0.1/node_modules/strip-ansi
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/tempy points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/tempy@1.0.1/node_modules/tempy
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/typescript points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/typescript@5.4.5/node_modules/typescript
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/@swc/core points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@swc+core@1.10.9/node_modules/@swc/core
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/@swc/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@swc+jest@0.2.37_@swc+core@1.10.9/node_modules/@swc/jest
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/ts-pattern points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/ts-pattern@5.6.2/node_modules/ts-pattern
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/@codspeed/benchmark.js-plugin points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@codspeed+benchmark.js-plugin@3.1.1_benchmark@2.1.4/node_modules/@codspeed/benchmark.js-plugin
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/replace-string points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/replace-string@3.1.0/node_modules/replace-string
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/fs-jetpack points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/fs-jetpack@5.1.0/node_modules/fs-jetpack
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/execa points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/execa@5.1.1/node_modules/execa
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/terminal-link points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/terminal-link@2.1.1/node_modules/terminal-link
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/kleur points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/kleur@4.1.5/node_modules/kleur
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/get-platform/node_modules/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/jest@29.7.0_@types+node@18.19.31_ts-node@10.9.2_@swc+core@1.10.9_@types+node@18.19.31_typescript@5.4.5_/node_modules/jest
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/debug/node_modules/@types/node points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+node@18.19.31/node_modules/@types/node
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/debug/node_modules/@types/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/@types+jest@29.5.14/node_modules/@types/jest
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/debug/node_modules/jest-junit points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/jest-junit@16.0.0/node_modules/jest-junit
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/debug/node_modules/strip-ansi points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/strip-ansi@6.0.1/node_modules/strip-ansi
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/debug/node_modules/typescript points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/typescript@5.4.5/node_modules/typescript
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/debug/node_modules/esbuild points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/esbuild@0.24.2/node_modules/esbuild
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/debug/node_modules/kleur points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/kleur@4.1.5/node_modules/kleur
ERROR: noBrokenSymlinks: the symlink /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/packages/debug/node_modules/jest points to a missing target /nix/store/6d9hc3ahy2fig3z43xbjnjppn2c4ik3x-prisma-6.3.0/lib/prisma/node_modules/.pnpm/jest@29.7.0_@types+node@18.19.31_ts-node@10.9.2_@swc+core@1.10.9_@types+node@18.19.31_typescript@5.4.5_/node_modules/jest
ERROR: noBrokenSymlinks: found 115 dangling symlinks and 0 reflexive symlinks
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12, NixOS, 25.05 (Warbler), 25.05.20250207.a3eaf5e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/yw0fhl1cpdi221zhbx2pgi05ykqz636d-source`

### Notify maintainers

@aqrln 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/380427
