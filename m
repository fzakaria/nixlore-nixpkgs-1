From: "zeri42" <zeri42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ghdl-llvm
Date: Fri, 08 Dec 2023 10:44:36 +0000
Message-ID: <272877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272877
X-GitHub-Login: zeri42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

type: 
```
nix-shell -p ghdl-llvm --pure
```

### Build log

```
> nix-shell -p ghdl-llvm --pure
this derivation will be built:
  /nix/store/x4vvwny642cixvjdw20drnk77nafpnnj-ghdl-llvm-3.0.0.drv
building '/nix/store/x4vvwny642cixvjdw20drnk77nafpnnj-ghdl-llvm-3.0.0.drv'...
unpacking sources
unpacking source archive /nix/store/arn1yyzddmw3glqsxq5gl0jl0kclcn28-source
source root is source
patching sources
updateAutotoolsGnuConfigScriptsPhase
configuring
configure flags: --prefix=/nix/store/pbzagb4xc0lchwq7kk273jin6dlchamr-ghdl-llvm-3.0.0 --disable-werror --enable-synth --with-llvm-config=/nix/store/waq6fnibkdvq7rmglm86yk95dfg87lj5-llvm-16.0.6-dev/bin/llvm-config
gcc (GCC) 12.3.0
Copyright (C) 2022 Free Software Foundation, Inc.
This is free software; see the source for copying conditions.  There is NO
warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

Use full IEEE library
Build machine is: x86_64-unknown-linux-gnu
Unhandled version llvm 16.0.6
error: builder for '/nix/store/x4vvwny642cixvjdw20drnk77nafpnnj-ghdl-llvm-3.0.0.drv' failed with exit code 1;
       last 10 log lines:
       > configuring
       > configure flags: --prefix=/nix/store/pbzagb4xc0lchwq7kk273jin6dlchamr-ghdl-llvm-3.0.0 --disable-werror --enable-synth --with-llvm-config=/nix/store/waq6fnibkdvq7rmglm86yk95dfg87lj5-llvm-16.0.6-dev/bin/llvm-config
       > gcc (GCC) 12.3.0
       > Copyright (C) 2022 Free Software Foundation, Inc.
       > This is free software; see the source for copying conditions.  There is NO
       > warranty; not even for MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
       >
       > Use full IEEE library
       > Build machine is: x86_64-unknown-linux-gnu
       > Unhandled version llvm 16.0.6
       For full logs, run 'nix log /nix/store/x4vvwny642cixvjdw20drnk77nafpnnj-ghdl-llvm-3.0.0.drv'.

```

### Additional context

I have none.

### Notify maintainers

@eclairevoyant  @Lucus16  @thoughtpolice 


### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 23.11 (Tapir), 23.11.1494.b4372c4924d9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11"`
 - channels(zeri): `"home-manager, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/272877
