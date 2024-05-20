From: "jshort" <jshort@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 6.2.8 -> 6.2.9
Date: Mon, 20 May 2024 17:25:22 +0000
Message-ID: <313187.c2120881884@nixpkgs.nixlore.dev>
In-Reply-To: <313187@nixpkgs.nixlore.dev>
References: <313187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313187#issuecomment-2120881884
X-GitHub-Login: jshort
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[ 99%] Linking CXX executable etterminal
[ 99%] Linking CXX executable etserver
[ 99%] Built target etterminal
[ 99%] Built target etserver
[100%] Linking CXX executable et
[100%] Built target et
buildPhase completed in 56 seconds
Running phase: checkPhase
check flags: SHELL=/nix/store/lp3ginchcanhcj4dgw6yzdgv8bgdkm1v-bash-5.2p26/bin/bash VERBOSE=y test
Running tests...
/nix/store/m6r7cw90g4l3clba3fdl3fdvdfkm35gb-cmake-3.29.1/bin/ctest --force-new-ctest-process
Test project /tmp/nix-build-eternal-terminal-6.2.9.drv-0/source/build
    Start 1: et-test
1/1 Test #1: et-test ..........................   Passed  163.40 sec

100% tests passed, 0 tests failed out of 1

Total Test time (real) = 163.41 sec
checkPhase completed in 2 minutes 44 seconds
Running phase: installPhase
install flags: -j10 SHELL=/nix/store/lp3ginchcanhcj4dgw6yzdgv8bgdkm1v-bash-5.2p26/bin/bash install
[  1%] Built target generated-code
[ 13%] Built target et-lib
[ 18%] Built target HtmCommon
[ 26%] Built target TerminalCommon
[ 85%] Built target Catch2
[ 87%] Built target htmd
[ 89%] Built target htm
[ 91%] Built target etserver
[ 92%] Built target etterminal
[ 94%] Built target et
[ 95%] Built target Catch2WithMain
[100%] Built target et-test
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/2ykvhkr0m3hqv46lczs2xz03gkgdjqd5-eternal-terminal-6.2.9/bin/etserver
-- Installing: /nix/store/2ykvhkr0m3hqv46lczs2xz03gkgdjqd5-eternal-terminal-6.2.9/bin/etterminal
-- Installing: /nix/store/2ykvhkr0m3hqv46lczs2xz03gkgdjqd5-eternal-terminal-6.2.9/bin/et
-- Installing: /nix/store/2ykvhkr0m3hqv46lczs2xz03gkgdjqd5-eternal-terminal-6.2.9/bin/htm
-- Installing: /nix/store/2ykvhkr0m3hqv46lczs2xz03gkgdjqd5-eternal-terminal-6.2.9/bin/htmd
Running phase: fixupPhase
checking for references to /private/tmp/nix-build-eternal-terminal-6.2.9.drv-0/ in /nix/store/2ykvhkr0m3hqv46lczs2xz03gkgdjqd5-eternal-terminal-6.2.9...
patching script interpreter paths in /nix/store/2ykvhkr0m3hqv46lczs2xz03gkgdjqd5-eternal-terminal-6.2.9
stripping (with command strip and flags -S) in  /nix/store/2ykvhkr0m3hqv46lczs2xz03gkgdjqd5-eternal-terminal-6.2.9/bin
/nix/store/2ykvhkr0m3hqv46lczs2xz03gkgdjqd5-eternal-terminal-6.2.9

 ❯ result/bin/et --version                                                                                                                                         
et version 6.2.9

 ✔  jwshort@LAPTOP  ~/gitworkspaces/nixpkgs/pkgs/tools/networking/eternal-terminal   6.2.9 
 ❯ result/bin/et dev:8080
```
