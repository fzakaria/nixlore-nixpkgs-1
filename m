From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 1.16.2 -> 1.17.1
Date: Tue, 11 Mar 2025 00:58:14 +0000
Message-ID: <388848.c2712185188@nixpkgs.nixlore.dev>
In-Reply-To: <388848@nixpkgs.nixlore.dev>
References: <388848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388848#issuecomment-2712185188
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, forgot I kicked this off
```bash
podman-desktop-x86_64-darwin> dist/extension.js  917.45 kB │ map: 483.38 kB
podman-desktop-x86_64-darwin> ✓ built in 461ms
podman-desktop-x86_64-darwin> Copying files to /private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/extensions/kubectl-cli/builtin/kubectl-cli.cdix
podman-desktop-x86_64-darwin> Zipping files to /private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/extensions/kubectl-cli/kubectl-cli.cdix
podman-desktop-x86_64-darwin>   • electron-builder  version=25.1.8 os=24.3.0
podman-desktop-x86_64-darwin>   • loaded configuration  file=/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/.electron-builder.config.cjs
podman-desktop-x86_64-darwin>   • description is missed in the package.json  appPackageFile=/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/package.json
podman-desktop-x86_64-darwin>   • author is missed in the package.json  appPackageFile=/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/package.json
podman-desktop-x86_64-darwin>   • writing effective config  file=dist/builder-effective-config.yaml
podman-desktop-x86_64-darwin>   • skipped dependencies rebuild  reason=npmRebuild is set to false
podman-desktop-x86_64-darwin>   • packaging       platform=darwin arch=x64 electron=34.3.0 appOutDir=dist/mac
podman-desktop-x86_64-darwin>   • copying Electron  source=/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/electron-dist/Electron.app destination=/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/sour
ce/dist/mac/Electron.app
podman-desktop-x86_64-darwin>   ⨯ spawn EPERM     failedTask=build stackTrace=Error: spawn EPERM
podman-desktop-x86_64-darwin>     at ChildProcess.spawn (node:internal/child_process:420:11)
podman-desktop-x86_64-darwin>     at spawn (node:child_process:753:9)
podman-desktop-x86_64-darwin>     at execFile (node:child_process:346:17)
podman-desktop-x86_64-darwin>     at /private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/builder-util/src/util.ts:99:13
podman-desktop-x86_64-darwin>     at new Promise (<anonymous>)
podman-desktop-x86_64-darwin>     at exec (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/builder-util/src/util.ts:98:10)
podman-desktop-x86_64-darwin>     at getValidIdentities (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:241:11)
podman-desktop-x86_64-darwin>     at _findIdentity (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:276:23)
podman-desktop-x86_64-darwin>     at findIdentity (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/app-builder-lib/src/codeSign/macCodeSign.ts:330:14)
podman-desktop-x86_64-darwin>     at MacPackager.sign (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:246:36)
podman-desktop-x86_64-darwin>     at /private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:498:11
podman-desktop-x86_64-darwin> From previous event:
podman-desktop-x86_64-darwin>     at processImmediate (node:internal/timers:491:21)
podman-desktop-x86_64-darwin> From previous event:
podman-desktop-x86_64-darwin>     at readDirectoryAndSign (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:496:29)
podman-desktop-x86_64-darwin>     at MacPackager.signApp (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:506:11)
podman-desktop-x86_64-darwin>     at MacPackager.doSignAfterPack (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/app-builder-lib/src/platformPackager.ts:346:21)
podman-desktop-x86_64-darwin>     at MacPackager.doPack (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/app-builder-lib/src/platformPackager.ts:331:7)
podman-desktop-x86_64-darwin>     at MacPackager.pack (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/app-builder-lib/src/macPackager.ts:215:9)
podman-desktop-x86_64-darwin>     at Packager.doBuild (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/app-builder-lib/src/packager.ts:459:9)
podman-desktop-x86_64-darwin>     at executeFinally (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/builder-util/src/promise.ts:12:14)
podman-desktop-x86_64-darwin>     at Packager.build (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/app-builder-lib/src/packager.ts:393:31)
podman-desktop-x86_64-darwin>     at executeFinally (/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/node_modules/builder-util/src/promise.ts:12:14)
