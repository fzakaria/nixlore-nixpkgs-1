From: "vytskalt" <vytskalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: skia (cross compilation to aarch64)
Date: Mon, 12 Aug 2024 21:22:39 +0000
Message-ID: <334240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334240
X-GitHub-Login: vytskalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
```
cd nixpkgs
nix build .#pkgsCross.aarch64-multiplatform.skia
```
### Build log
```
sourcing setup hook '/nix/store/gnpcb3w9y2vikmmihvhgd07hqacv6c2f-gn-unstable-2020-03-09/nix-support/setup-hook'
sourcing setup hook '/nix/store/4mwzwdhdiqviz9bsb4i8ngy5j04qkvf5-ninja-1.12.1/nix-support/setup-hook'
sourcing setup hook '/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/nix-support/setup-hook'
sourcing setup hook '/nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/89m0zcagpy9q4x76w074kldcsbf9fmxs-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh'
sourcing setup hook '/nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh'
sourcing setup hook '/nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh'
sourcing setup hook '/nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh'
sourcing setup hook '/nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh'
sourcing setup hook '/nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh'
sourcing setup hook '/nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh'
sourcing setup hook '/nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh'
sourcing setup hook '/nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh'
sourcing setup hook '/nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh'
sourcing setup hook '/nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh'
sourcing setup hook '/nix/store/aazf105snicrlvyzzbdj85sx4179rpfp-set-source-date-epoch-to-latest.sh'
sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
sourcing setup hook '/nix/store/phpsxmp59kb72yzhj1z38gkidz5jmbxm-aarch64-unknown-linux-gnu-gcc-wrapper-13.3.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/75zikp1w9gmmpjmb8py4z8wqp4hmkd7l-aarch64-unknown-linux-gnu-binutils-wrapper-2.42/nix-support/setup-hook'
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/gnpcb3w9y2vikmmihvhgd07hqacv6c2f-gn-unstable-2020-03-09
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/gnpcb3w9y2vikmmihvhgd07hqacv6c2f-gn-unstable-2020-03-09
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/4mwzwdhdiqviz9bsb4i8ngy5j04qkvf5-ninja-1.12.1
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/4mwzwdhdiqviz9bsb4i8ngy5j04qkvf5-ninja-1.12.1
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/dv5vgsw8naxnkcc88x78vprbnn1pp44y-patchelf-0.15.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/i4iynx9axbq23sd0gyrc5wdb46zz6z8l-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/89m0zcagpy9q4x76w074kldcsbf9fmxs-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/89m0zcagpy9q4x76w074kldcsbf9fmxs-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
...skipping...
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/32wfy3yna866p6i1f0z80hhpk0x15sqa-libxcb-aarch64-unknown-linux-gnu-1.17.0-dev
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/b2khwdqr1k1l4ccqw3dl728yg79ifkxs-libxcb-aarch64-unknown-linux-gnu-1.17.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/b2khwdqr1k1l4ccqw3dl728yg79ifkxs-libxcb-aarch64-unknown-linux-gnu-1.17.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/2bnj0avjsjfd1cgzsgngrxk8akjwccwm-libX11-aarch64-unknown-linux-gnu-1.8.9
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/2bnj0avjsjfd1cgzsgngrxk8akjwccwm-libX11-aarch64-unknown-linux-gnu-1.8.9
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/8ll6vpbwkznqddyna3f7w3vvbqx5gn90-vulkan-headers-aarch64-unknown-linux-gnu-1.3.283.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/8ll6vpbwkznqddyna3f7w3vvbqx5gn90-vulkan-headers-aarch64-unknown-linux-gnu-1.3.283.0
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/jly7k8im6wfwvawz5hk92cl40qyvs31z-vulkan-memory-allocator-3.1.0
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/jly7k8im6wfwvawz5hk92cl40qyvs31z-vulkan-memory-allocator-3.1.0
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/mr6xxni6dryzqfnci95bpxa987wr3f30-skia-a747f7e
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/mr6xxni6dryzqfnci95bpxa987wr3f30-skia-a747f7e
source root is skia-a747f7e
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
evaling implicit 'postPatch' string hook
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: configurePhase
calling 'preConfigure' function hook '_multioutConfig'
ERROR at //gn/BUILDCONFIG.gn:97:14: Script returned non-zero exit code.
  is_clang = exec_script("//gn/is_clang.py",
             ^----------
Current dir: /build/skia-a747f7e/build/
Command: python3 /build/skia-a747f7e/gn/is_clang.py cc c++
Returned 1.
stderr:

/nix/store/i1x9sidnvhhbbha2zhgpxkhpysw6ajmr-bash-5.2p26/bin/sh: line 1: cc: command not found
Traceback (most recent call last):
  File "/build/skia-a747f7e/gn/is_clang.py", line 14, in <module>
    if (b'clang' in subprocess.check_output('%s --version' % cc, shell=True) and
                    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/python3.12/subprocess.py", line 466, in check_output
    return run(*popenargs, stdout=PIPE, timeout=timeout, check=True,
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/l014xp1qxdl6gim3zc0jv3mpxhbp346s-python3-3.12.4/lib/python3.12/subprocess.py", line 571, in run
    raise CalledProcessError(retcode, process.args,
subprocess.CalledProcessError: Command 'cc --version' returned non-zero exit status 127.
```
### Additional context

N/A

### Notify maintainers

@fgaz

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.32, NixOS, 24.05 (Uakari), 24.05.20240531.805a384`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/i1aw9jjgxcvyd642s12kw3iasmarwd42-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/334240
