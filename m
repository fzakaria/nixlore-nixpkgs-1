From: "maixnor" <maixnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ripgrep-all
Date: Thu, 16 Nov 2023 15:00:01 +0000
Message-ID: <267904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267904
X-GitHub-Login: maixnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build ripgrep-all

### Build log
```
error: builder for '/nix/store/hh58fxsvz7fyfi2brkm23z6didvqv0pm-ripgrep-all-0.9.6.drv' failed with exit code 1;
       last 10 log lines:
       > adapter: poppler
       > adapter: poppler
       > adapter: zip
       > adapter: poppler
       > adapter: pandoc
       > Unknown option --atx-headers.
       > Try pandoc --help for more information.
       > Error: Broken pipe (os error 32)
       > -------------------------------------------------------------------------------
       > ERROR: test1 failed! Could not find the word 'hello' 26 times in the sample data.
       For full logs, run 'nix log /nix/store/hh58fxsvz7fyfi2brkm23z6didvqv0pm-ripgrep-all-0.9.6.drv'.
error: 1 dependencies of derivation '/nix/store/520li0djyxsn7i1y1wzwx8p91h0ddcl2-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/i6vyk9fln0g4rfi73s120gcjiq0kh4w4-home-manager-generation.drv' failed to build
```
### Additional context

built with home-manager

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
warning: unknown setting 'allowUnfree'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.54, NixOS, 23.05 (Stoat), 23.05.3701.e9b4b56e5a20`
 - multi-user?: `yes`
 - sandbox: `yes`
warning: unknown setting 'allowUnfree'
 - version: `nix-env (Nix) 2.13.5`
warning: unknown setting 'allowUnfree'
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267904
