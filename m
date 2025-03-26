From: "ImSapphire" <ImSapphire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bs-manager: Can't install mods
Date: Wed, 26 Mar 2025 00:45:49 +0000
Message-ID: <393255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393255
X-GitHub-Login: ImSapphire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Unable to install mods with bs-manager packed in nixpkgs.

### Steps to reproduce

- Install the package
- Open BSManager and create or select an instance
- Go to the mods tab and try to click install
- IPA installation fails

### Expected behaviour

IPA should install properly

### Screenshots

_No response_

### Relevant log output

```console
Mar 25 19:38:35 asphodel bs-manager[115437]: 19:38:35.997 › INSTALL MOD BSIPA for version 1.40.0 - undefined
Mar 25 19:38:35 asphodel bs-manager[115437]: 19:38:35.997 › Clearing IPA folder
Mar 25 19:38:35 asphodel bs-manager[115437]: 19:38:35.998 › Deleting folder "/home/sapphire/BSManager/BSInstances/1.40.0/IPA/Data" { recursive: true, force: true }
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.000 › Deleting folder "/home/sapphire/BSManager/BSInstances/1.40.0/IPA/Libs" { recursive: true, force: true }
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.001 › Deleting file "/home/sapphire/BSManager/BSInstances/1.40.0/IPA/winhttp.dll"
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.001 › IPA folder cleared successfully
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.001 › Start download mod zip BSIPA /cdn/mod/ff100424a1dca0e67511d562620f597f.zip
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.002 › Download mod zip https:/beatmods.com/cdn/mod/ff100424a1dca0e67511d562620f597f.zip
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.347 › Mod zip download end BSIPA /cdn/mod/ff100424a1dca0e67511d562620f597f.zip
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.403 › Start extracting mod zip BSIPA to /home/sapphire/BSManager/BSInstances/1.40.0
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.467 › Mod zip extraction end BSIPA to /home/sapphire/BSManager/BSInstances/1.40.0 success: true
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.467 › executeBSIPA 1.40.0 [ '-n' ]
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.468 › Could not find BSManager WINEPREFIX path, using system's default value instead
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.468 › Linux spawn env {}
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.468 › Linux spawn command
Mar 25 19:38:36 asphodel bs-manager[115437]: > "/home/sapphire/.local/share/Steam/steamapps/common/Proton 9.0 (Beta)/files/bin/wine64" "/home/sapphire/BSManager/BSInstances/1.40.0/IPA.exe" "/home/sap>
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.486 › IPA process stderr Could not start dynamically linked executable: /home/sapphire/.local/share/Steam/steamapps/common/Proton 9.0 (Beta)/file>
Mar 25 19:38:36 asphodel bs-manager[115437]: NixOS cannot run dynamically linked executables intended for generic
Mar 25 19:38:36 asphodel bs-manager[115437]: linux environments out of the box. For more information, see:
Mar 25 19:38:36 asphodel bs-manager[115437]: https://nix.dev/permalink/stub-ld
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.487 › Ipa process exist with non 0 code 127
Mar 25 19:38:36 asphodel bs-manager[115437]: 19:38:36.487 › Error: BSIPA failed to install
Mar 25 19:38:36 asphodel bs-manager[115437]:     at /nix/store/k4w7w5ky4mq2fz88ajnv5yp0rwqm7zr0-bs-manager-1.5.2/opt/BSManager/resources/dist/main/main.js:14:1216395
Mar 25 19:38:36 asphodel bs-manager[115437]:     at processTicksAndRejections (node:internal/process/task_queues:95:5) cannot-install-bsipa null
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.19, NixOS, 25.05 (Warbler), 25.05.20250322.1e5b653`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/fnc4632ncr5k5la19gp2gb255dx8pi9x-source`

### Notify maintainers

@Mistyttm @Scrumplex 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/393255
