From: "DerDennisOP" <DerDennisOP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pythonPackages.pynndescent
Date: Mon, 29 Jan 2024 03:24:54 +0000
Message-ID: <284668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284668
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build pythonPackages.pynndescent

### Build log

```
warning: Git tree '/home/dennis/repos/RoutineAI' is dirty
evaluating derivation 'git+file:///home/dennis/repos/RoutineAI#devShells.x86_64-linux.default'direnv: ([direnv export zsh]) is taking a while to execute. Use CTRL-C to give up.
error: builder for '/nix/store/zq2maq7q3jns86v8nsrxqqc7szvjdx1d-python3.11-pynndescent-0.5.11.drv' failed with exit code 1;
       last 10 log lines:
       > unpacking source archive /nix/store/bl0lk5m4i61libjq3zs8f1v1bsdfpd2z-pynndescent-0.5.11.tar.gz
       > source root is pynndescent-0.5.11
       > setting SOURCE_DATE_EPOCH to timestamp 1700506216 of file pynndescent-0.5.11/setup.cfg
       > Running phase: patchPhase
       > applying patch /nix/store/ddg3fz50r4fa3fzrhbq05qv062cz6x2b-86e0d716a3a4d5f4e6a0a3c2952f6fe339524e96.patch
       > patching file pynndescent/tests/test_distances.py
       > Reversed (or previously applied) patch detected!  Assume -R? [n]
       > Apply anyway? [n]
       > Skipping patch.
       > 5 out of 5 hunks ignored -- saving rejects to file pynndescent/tests/test_distances.py.rej
       For full logs, run 'nix log /nix/store/zq2maq7q3jns86v8nsrxqqc7szvjdx1d-python3.11-pynndescent-0.5.11.drv'.
error: 1 dependencies of derivation '/nix/store/1vr6s9f0y6kzp5gkgn534ni7ms7mml6i-python3-3.11.7-env.drv' failed to build
error: 1 dependencies of derivation '/nix/store/5jy0qqizgraywqm7pcyb3l6in47mramn-nix-shell-env.drv' failed to build
```

### Notify maintainers

@Mic92 

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.13, NixOS, 24.05 (Uakari), 24.05.20240125.ae5c332`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284668
