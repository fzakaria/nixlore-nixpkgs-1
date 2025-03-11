From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman-desktop: 1.16.2 -> 1.17.1
Date: Tue, 11 Mar 2025 01:39:49 +0000
Message-ID: <388848.c2712270262@nixpkgs.nixlore.dev>
In-Reply-To: <388848@nixpkgs.nixlore.dev>
References: <388848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388848#issuecomment-2712270262
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. Yeah, build worked fine on my macbook, too. 


```bash
podman-desktop> Copying files to /private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/extensions/kubectl-cli/builtin/kubectl-cli.cdix
podman-desktop> Zipping files to /private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/extensions/kubectl-cli/kubectl-cli.cdix
podman-desktop>   • electron-builder  version=25.1.8 os=24.3.0
podman-desktop>   • loaded configuration  file=/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/.electron-builder.config.cjs
podman-desktop>   • description is missed in the package.json  appPackageFile=/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/package.json
podman-desktop>   • author is missed in the package.json  appPackageFile=/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/package.json
podman-desktop>   • writing effective config  file=dist/builder-effective-config.yaml
podman-desktop>   • skipped dependencies rebuild  reason=npmRebuild is set to false
podman-desktop>   • packaging       platform=darwin arch=x64 electron=34.3.0 appOutDir=dist/mac
podman-desktop>   • copying Electron  source=/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/electron-dist/Electron.app destination=/private/tmp/nix-build-podman-desktop-1.17.1.drv-0/source/dist/mac/Electron.app
podman-desktop>   • skipped macOS application code signing  reason=cannot find valid "Developer ID Application" identity or custom non-Apple code signing certificate, it could cause some undefined behaviour, e.g. macOS localized description not visible, see https://electron.build/code-signing allIdentities=     0 identities found
podman-desktop>                                                 Valid identities only
podman-desktop>      0 valid identities found
podman-desktop> buildPhase completed in 45 seconds
podman-desktop> Running phase: installPhase
podman-desktop> Running phase: fixupPhase
podman-desktop> checking for references to /private/tmp/nix-build-podman-desktop-1.17.1.drv-0/ in /nix/store/ahbqvp1xs9jql97yqgj9c5kvsrk0m7py-podman-desktop-1.17.1...
podman-desktop> patching script interpreter paths in /nix/store/ahbqvp1xs9jql97yqgj9c5kvsrk0m7py-podman-desktop-1.17.1
podman-desktop> stripping (with command strip and flags -S) in  /nix/store/ahbqvp1xs9jql97yqgj9c5kvsrk0m7py-podman-desktop-1.17.1/Applications
podman-desktop> signing /nix/store/ahbqvp1xs9jql97yqgj9c5kvsrk0m7py-podman-desktop-1.17.1
