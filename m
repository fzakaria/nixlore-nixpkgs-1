From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: init at 0.6.2
Date: Wed, 02 Oct 2024 08:59:21 +0000
Message-ID: <345444.c2387968392@nixpkgs.nixlore.dev>
In-Reply-To: <345444@nixpkgs.nixlore.dev>
References: <345444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345444#issuecomment-2387968392
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 345444` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- beszel
```txt
beszel> npm error code 1
beszel> npm error path /private/tmp/nix-build-beszel-0.5.0.drv-0/source/beszel/site/node_modules/esbuild
beszel> npm error command failed
beszel> npm error command sh -c node install.js
beszel> npm error [esbuild] Failed to find package "@esbuild/darwin-x64" on the file system
beszel> npm error
beszel> npm error This can happen if you use the "--no-optional" flag. The "optionalDependencies"
beszel> npm error package.json feature is used by esbuild to install the correct binary executable
beszel> npm error for your current platform. This install script will now attempt to work around
beszel> npm error this. If that fails, you need to remove the "--no-optional" flag to use esbuild.
beszel> npm error
beszel> npm error [esbuild] Trying to install package "@esbuild/darwin-x64" using npm
beszel> npm error [esbuild] Failed to install package "@esbuild/darwin-x64" using npm: Command failed: npm install --loglevel=error --prefer-offline --no-audit --progress=false @esbuild/darwin-x64@0.21.5
beszel> npm error npm error code ENOTCACHED
beszel> npm error npm error request to https://registry.npmjs.org/@esbuild%2fdarwin-x64 failed: cache mode is 'only-if-cached' but no cached response is available.
beszel> npm error npm error Log files were not written due to an error writing to the directory: /nix/store/ag4lal4pnjbiczrvhwmj1zrc129k25vm-beszel-0.5.0-npm-deps/_logs
beszel> npm error npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
beszel> npm error
beszel> npm error [esbuild] Trying to download "https://registry.npmjs.org/@esbuild/darwin-x64/-/darwin-x64-0.21.5.tgz"
beszel> npm error [esbuild] Failed to download "https://registry.npmjs.org/@esbuild/darwin-x64/-/darwin-x64-0.21.5.tgz": unable to get local issuer certificate
beszel> npm error /private/tmp/nix-build-beszel-0.5.0.drv-0/source/beszel/site/node_modules/esbuild/install.js:273
beszel> npm error         throw new Error(`Failed to install package "${pkg}"`);
beszel> npm error               ^
beszel> npm error
beszel> npm error Error: Failed to install package "@esbuild/darwin-x64"
beszel> npm error     at checkAndPreparePackage (/private/tmp/nix-build-beszel-0.5.0.drv-0/source/beszel/site/node_modules/esbuild/install.js:273:15)
beszel> npm error     at process.processTicksAndRejections (node:internal/process/task_queues:95:5)
beszel> npm error
beszel> npm error Node.js v20.17.0
beszel> npm error Log files were not written due to an error writing to the directory: /nix/store/ag4lal4pnjbiczrvhwmj1zrc129k25vm-beszel-0.5.0-npm-deps/_logs
beszel> npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
```
