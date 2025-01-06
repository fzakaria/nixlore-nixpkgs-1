From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabinpkg: 0.10.1 -> 0.11.0, renamed from poac
Date: Mon, 06 Jan 2025 01:27:43 +0000
Message-ID: <371042.c2571854931@nixpkgs.nixlore.dev>
In-Reply-To: <371042@nixpkgs.nixlore.dev>
References: <371042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371042#issuecomment-2571854931
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 371042`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- cabin

  :white_check_mark: 1 package built:

- cabin-fonts
```
cabin> Running phase: buildPhase
cabin> build flags: SHELL=/nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash RELEASE=1
cabin> /nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash: line 1: git: command not found
cabin> /nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash: line 1: git: command not found
cabin> /nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash: line 1: git: command not found
cabin> Requested 'tbb < 2022.0.0' but version of oneAPI Threading Building Blocks (oneTBB) is 2022.0.0
cabin> You may find new versions of oneAPI Threading Building Blocks (oneTBB) at https://github.com/oneapi-src/oneTBB
cabin> Requested 'tbb < 2022.0.0' but version of oneAPI Threading Building Blocks (oneTBB) is 2022.0.0
cabin> You may find new versions of oneAPI Threading Building Blocks (oneTBB) at https://github.com/oneapi-src/oneTBB
cabin> Error: tbb >= 2021.5.0, tbb < 2022.0.0 not found
cabin> make: *** [Makefile:67: check_deps] Error 1
error: builder for '/nix/store/hsv22z2jxv9s00hp3rvsn1pw2fp5gmzn-cabin-0.11.0.drv' failed with exit code 2;
       last 18 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/lv14b5dvzrbydr0xxxk2s4nqq6kn7f32-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > build flags: SHELL=/nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash RELEASE=1
       > /nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash: line 1: git: command not found
       > /nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash: line 1: git: command not found
       > /nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash: line 1: git: command not found
       > Requested 'tbb < 2022.0.0' but version of oneAPI Threading Building Blocks (oneTBB) is 2022.0.0
       > You may find new versions of oneAPI Threading Building Blocks (oneTBB) at https://github.com/oneapi-src/oneTBB
       > Requested 'tbb < 2022.0.0' but version of oneAPI Threading Building Blocks (oneTBB) is 2022.0.0
       > You may find new versions of oneAPI Threading Building Blocks (oneTBB) at https://github.com/oneapi-src/oneTBB
       > Error: tbb >= 2021.5.0, tbb < 2022.0.0 not found
       > make: *** [Makefile:67: check_deps] Error 1
```
