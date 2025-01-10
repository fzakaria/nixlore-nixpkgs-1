From: "minhtrancccp" <minhtrancccp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bat: 0.24.0 -> 0.25.0
Date: Fri, 10 Jan 2025 10:10:46 +0000
Message-ID: <371913.c2582275938@nixpkgs.nixlore.dev>
In-Reply-To: <371913@nixpkgs.nixlore.dev>
References: <371913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371913#issuecomment-2582275938
X-GitHub-Login: minhtrancccp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh hmm
> ## `nixpkgs-review` result
> 
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review`
> ### `aarch64-darwin`
> ❌ 2 packages failed to build:
> 
> 
> ✅ 7 packages built:
> 
> 
> tests for those two failed, here's the test output:
> 
> ```
> error: builder for '/nix/store/ddkhgq9zjgmzsmypfzn1g67ap4nwkhy7-batpipe-2024.07.10.drv' failed with exit code 2;
>        last 19 log lines:
>        > Running phase: unpackPhase
>        > unpacking source archive /nix/store/dzpxvlimqy8dafipmlp04yp6v8pssyx5-bat-extras-2024.07.10
>        > source root is bat-extras-2024.07.10
>        > Running phase: patchPhase
>        > patching script interpreter paths in bin/batpipe
>        > bin/batpipe: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash"
>        > Running phase: updateAutotoolsGnuConfigScriptsPhase
>        > Running phase: checkPhase
>        > --------------------------------------------------------------------------------
>        > | Test Suite: batpipe                                                          |
>        > --------------------------------------------------------------------------------
>        > [FAIL] batpipe_term_width   :: Mismatched STDOUT snapshot.
>        > [PASS] detected_bash_shell  :: 911 ms
>        > [PASS] detected_fish_shell  :: 1953 ms
>        > [PASS] viewer_gzip          :: 1674 ms
>        >
>        > Totals:
>        >     PASS: 3 / 4
>        >     FAIL: 1 / 4
>        For full logs, run 'nix log /nix/store/ddkhgq9zjgmzsmypfzn1g67ap4nwkhy7-batpipe-2024.07.10.drv'.
> error: builder for '/nix/store/w16qss4v19rbp5aa8k6142f0dxk8js0m-batgrep-2024.07.10.drv' failed with exit code 2;
>        last 28 log lines:
>        > Running phase: unpackPhase
>        > unpacking source archive /nix/store/dzpxvlimqy8dafipmlp04yp6v8pssyx5-bat-extras-2024.07.10
>        > source root is bat-extras-2024.07.10
>        > Running phase: patchPhase
>        > patching script interpreter paths in bin/batgrep
>        > bin/batgrep: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/5wjj1f3pa1ndi3kvskm1fcs9kdy2xajf-bash-5.2p37/bin/bash"
>        > Running phase: updateAutotoolsGnuConfigScriptsPhase
>        > Running phase: checkPhase
>        > --------------------------------------------------------------------------------
>        > | Test Suite: batgrep                                                          |
>        > --------------------------------------------------------------------------------
>        > [PASS] help                 :: 2009 ms
>        > [PASS] option_context       :: 1426 ms
>        > [FAIL] output_with_color    :: Mismatched STDOUT snapshot.
>        > [PASS] output_without_color :: 1510 ms
>        > [FAIL] output_without_separator :: Mismatched STDOUT snapshot.
>        > [PASS] regular_file         :: 1412 ms
>        > [FAIL] respects_bat_style   :: Mismatched STDOUT snapshot.
>        > [PASS] sanity_rg_works      :: 78 ms
>        > [PASS] search_fixed         :: 1599 ms
>        > [PASS] search_from_stdin    :: 1451 ms
>        > [PASS] search_regex         :: 1413 ms
>        > [PASS] symlink_file         :: 632 ms
>        > [PASS] version              :: 672 ms
>        >
>        > Totals:
>        >     PASS: 10 / 13
>        >     FAIL: 3 / 13
>        For full logs, run 'nix log /nix/store/w16qss4v19rbp5aa8k6142f0dxk8js0m-batgrep-2024.07.10.drv'.
> error: 2 dependencies of derivation '/nix/store/k9whmhyqsbracwiil1gf8x0gi70shbmw-review-shell.drv' failed to build
> 
> 
> 2 packages failed to build:
> bat-extras.batgrep bat-extras.batpipe
> ```
> 
> https://github.com/eth-p/bat-extras looks like no commits for the last 5 months, so nothing to update to at this time. Should it be marked as broken? @bbigras what do you think?

i would like to make an issue over at the upstream repo, where can i find the test script for `bat-extras`? many thanks.
