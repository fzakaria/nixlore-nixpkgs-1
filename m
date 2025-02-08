From: "rohan-datar" <rohan-datar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tmuxPlugins.resurrect
Date: Sat, 08 Feb 2025 23:31:52 +0000
Message-ID: <380490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380490
X-GitHub-Login: rohan-datar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

Try to build `tmuxPlugins.resurrect`. I tried via home-manager. 

### Can Hydra reproduce this build failure?

Yes

### Link to Hydra build job

https://hydra.nixos.org/build/287964092

### Relevant log output

```console
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/b1lslyrp352w12m41ik8yxx8zz1p0n45-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Running phase: fixupPhase
@nix { "action": "setPhase", "phase": "fixupPhase" }
shrinking RPATHs of ELF executables and libraries in /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01
checking for references to /build/ in /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01...
patching script interpreter paths in /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/scripts/restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/scripts/tmux_spinner.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/scripts/check_tmux_version.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/scripts/save.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/strategies/vim_session.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/strategies/nvim_session.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/strategies/irb_default_strategy.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/strategies/mosh-client_default_strategy.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/tests/test_resurrect_restore.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/tests/test_resurrect_save.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/resurrect.tmux: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/save_command_strategies/pgrep.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/save_command_strategies/linux_procfs.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/save_command_strategies/gdb.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
/nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/save_command_strategies/ps.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/fd118hwh7d1ncib4mdw56ylv3g9k0iyj-bash-5.2p37/bin/bash"
ERROR: noBrokenSymlinks: the symlink /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/tests/helpers/helpers.sh points to a missing target /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/lib/tmux-test/tests/helpers/helpers.sh
ERROR: noBrokenSymlinks: the symlink /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/tests/run_tests_in_isolation points to a missing target /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/lib/tmux-test/tests/run_tests_in_isolation
ERROR: noBrokenSymlinks: the symlink /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/run_tests points to a missing target /nix/store/jmkvy216mirw8fzchnis8683si0bqgc3-tmuxplugin-resurrect-unstable-2022-05-01/share/tmux-plugins/resurrect/lib/tmux-test/run_tests
ERROR: noBrokenSymlinks: found 3 dangling symlinks and 0 reflexive symlinks
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.0, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`

### Notify maintainers

@RonanMacF 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/380490
