From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.pyinotify
Date: Fri, 19 Jul 2024 07:56:38 +0000
Message-ID: <328374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/328374
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Set config to unstable 
2. nix flake update
3. nixos-rebuild boot

### Build log

```
sourcing setup hook '/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/nix-support/setup-hook'
sourcing setup hook '/nix/store/1hqa3zqlphgd74c299dnmyz81q0iwkfz-wrap-python-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/dk1q4pj1d824fm7kvpryc4nmikb5hbih-make-shell-wrapper-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/jlcm4q3p5gzc9nfc8fxd8mkhcrv9zcrq-die-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/qiaig6v236qhwwa210bba4lrr64kgxla-ensure-newer-sources-hook/nix-support/setup-hook'
sourcing setup hook '/nix/store/3gfb1q8vrr3bxg8ni42lxvd5h30c498z-python-remove-tests-dir-hook/nix-support/setup-hook'
Sourcing python-remove-tests-dir-hook
sourcing setup hook '/nix/store/l4hjcm9yixhhs38s46xq98swr72sarwa-python-catch-conflicts-hook/nix-support/setup-hook'
Sourcing python-catch-conflicts-hook.sh
sourcing setup hook '/nix/store/v8zlacllym8pwlj0k8zbx9ink7bpka3g-python-remove-bin-bytecode-hook/nix-support/setup-hook'
Sourcing python-remove-bin-bytecode-hook.sh
sourcing setup hook '/nix/store/r2gkh7n1vqhqrabz5zagivaly65mli4h-setuptools-build-hook/nix-support/setup-hook'
Sourcing setuptools-build-hook
Using setuptoolsBuildPhase
sourcing setup hook '/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/nix-support/setup-hook'
sourcing setup hook '/nix/store/gd1x374fk2cdagbhlv7p76qa94rv0617-pypa-install-hook/nix-support/setup-hook'
Sourcing pypa-install-hook
Using pypaInstallPhase
sourcing setup hook '/nix/store/x5vzh94ga18lglvjjy9k80hsxrb3zwip-python-imports-check-hook.sh/nix-support/setup-hook'
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
sourcing setup hook '/nix/store/jkkbky5lab9lv0kfhwhw3ks44qyqvw9x-python-namespaces-hook.sh/nix-support/setup-hook'
Sourcing python-namespaces-hook
sourcing setup hook '/nix/store/bbv8dffvvj9q4ls90606yj2jk9d4mxry-python-output-dist-hook/nix-support/setup-hook'
Sourcing python-catch-conflicts-hook.sh
sourcing setup hook '/nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook/nix-support/setup-hook'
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
sourcing setup hook '/nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh'
sourcing setup hook '/nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh'
sourcing setup hook '/nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0/nix-support/setup-hook'
sourcing setup hook '/nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42/nix-support/setup-hook'
sourcing setup hook '/nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4/nix-support/setup-hook'
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/1hqa3zqlphgd74c299dnmyz81q0iwkfz-wrap-python-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/1hqa3zqlphgd74c299dnmyz81q0iwkfz-wrap-python-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/1hqa3zqlphgd74c299dnmyz81q0iwkfz-wrap-python-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/1hqa3zqlphgd74c299dnmyz81q0iwkfz-wrap-python-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/dk1q4pj1d824fm7kvpryc4nmikb5hbih-make-shell-wrapper-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/dk1q4pj1d824fm7kvpryc4nmikb5hbih-make-shell-wrapper-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/dk1q4pj1d824fm7kvpryc4nmikb5hbih-make-shell-wrapper-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/dk1q4pj1d824fm7kvpryc4nmikb5hbih-make-shell-wrapper-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/jlcm4q3p5gzc9nfc8fxd8mkhcrv9zcrq-die-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/jlcm4q3p5gzc9nfc8fxd8mkhcrv9zcrq-die-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/jlcm4q3p5gzc9nfc8fxd8mkhcrv9zcrq-die-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/jlcm4q3p5gzc9nfc8fxd8mkhcrv9zcrq-die-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/qiaig6v236qhwwa210bba4lrr64kgxla-ensure-newer-sources-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/qiaig6v236qhwwa210bba4lrr64kgxla-ensure-newer-sources-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/qiaig6v236qhwwa210bba4lrr64kgxla-ensure-newer-sources-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/qiaig6v236qhwwa210bba4lrr64kgxla-ensure-newer-sources-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/3gfb1q8vrr3bxg8ni42lxvd5h30c498z-python-remove-tests-dir-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/3gfb1q8vrr3bxg8ni42lxvd5h30c498z-python-remove-tests-dir-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/3gfb1q8vrr3bxg8ni42lxvd5h30c498z-python-remove-tests-dir-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/3gfb1q8vrr3bxg8ni42lxvd5h30c498z-python-remove-tests-dir-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/l4hjcm9yixhhs38s46xq98swr72sarwa-python-catch-conflicts-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/l4hjcm9yixhhs38s46xq98swr72sarwa-python-catch-conflicts-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/l4hjcm9yixhhs38s46xq98swr72sarwa-python-catch-conflicts-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/l4hjcm9yixhhs38s46xq98swr72sarwa-python-catch-conflicts-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/v8zlacllym8pwlj0k8zbx9ink7bpka3g-python-remove-bin-bytecode-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/v8zlacllym8pwlj0k8zbx9ink7bpka3g-python-remove-bin-bytecode-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/v8zlacllym8pwlj0k8zbx9ink7bpka3g-python-remove-bin-bytecode-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/v8zlacllym8pwlj0k8zbx9ink7bpka3g-python-remove-bin-bytecode-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/r2gkh7n1vqhqrabz5zagivaly65mli4h-setuptools-build-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/r2gkh7n1vqhqrabz5zagivaly65mli4h-setuptools-build-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/r2gkh7n1vqhqrabz5zagivaly65mli4h-setuptools-build-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/r2gkh7n1vqhqrabz5zagivaly65mli4h-setuptools-build-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/x03rhgdr578lszbh5kgxrngv9xm77gxb-python3.12-setuptools-70.0.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/x03rhgdr578lszbh5kgxrngv9xm77gxb-python3.12-setuptools-70.0.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/x03rhgdr578lszbh5kgxrngv9xm77gxb-python3.12-setuptools-70.0.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/x03rhgdr578lszbh5kgxrngv9xm77gxb-python3.12-setuptools-70.0.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/81wr46k0xy72wgg84p22gnkgiwb7lpfd-python3.12-wheel-0.43.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/81wr46k0xy72wgg84p22gnkgiwb7lpfd-python3.12-wheel-0.43.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/81wr46k0xy72wgg84p22gnkgiwb7lpfd-python3.12-wheel-0.43.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/81wr46k0xy72wgg84p22gnkgiwb7lpfd-python3.12-wheel-0.43.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/gd1x374fk2cdagbhlv7p76qa94rv0617-pypa-install-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/gd1x374fk2cdagbhlv7p76qa94rv0617-pypa-install-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/gd1x374fk2cdagbhlv7p76qa94rv0617-pypa-install-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/gd1x374fk2cdagbhlv7p76qa94rv0617-pypa-install-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/xckhrljlia3m0q4aisgdvgwpiprcvzfm-python3.12-installer-0.7.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/xckhrljlia3m0q4aisgdvgwpiprcvzfm-python3.12-installer-0.7.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/xckhrljlia3m0q4aisgdvgwpiprcvzfm-python3.12-installer-0.7.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/xckhrljlia3m0q4aisgdvgwpiprcvzfm-python3.12-installer-0.7.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/x5vzh94ga18lglvjjy9k80hsxrb3zwip-python-imports-check-hook.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/x5vzh94ga18lglvjjy9k80hsxrb3zwip-python-imports-check-hook.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/x5vzh94ga18lglvjjy9k80hsxrb3zwip-python-imports-check-hook.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/x5vzh94ga18lglvjjy9k80hsxrb3zwip-python-imports-check-hook.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/jkkbky5lab9lv0kfhwhw3ks44qyqvw9x-python-namespaces-hook.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/jkkbky5lab9lv0kfhwhw3ks44qyqvw9x-python-namespaces-hook.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/jkkbky5lab9lv0kfhwhw3ks44qyqvw9x-python-namespaces-hook.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/jkkbky5lab9lv0kfhwhw3ks44qyqvw9x-python-namespaces-hook.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/bbv8dffvvj9q4ls90606yj2jk9d4mxry-python-output-dist-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/bbv8dffvvj9q4ls90606yj2jk9d4mxry-python-output-dist-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/bbv8dffvvj9q4ls90606yj2jk9d4mxry-python-output-dist-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/bbv8dffvvj9q4ls90606yj2jk9d4mxry-python-output-dist-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/yq6n8b0mnk0qxzbs3ajsjcp8ziwqylrl-patchelf-0.15.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/iks1pihvbilsh5sy8qvpd638k422w9i8-update-autotools-gnu-config-scripts-hook
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/h9lc1dpi14z7is86ffhl3ld569138595-audit-tmpdir.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/m54bmrhj6fqz8nds5zcj97w9s9bckc9v-compress-man-pages.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/wgrbkkaldkrlrni33ccvm3b6vbxzb656-make-symlinks-relative.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/5yzw0vhkyszf2d179m0qfkgxmp5wjjx4-move-docs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/fyaryjvghbkpfnsyw97hb3lyb37s1pd6-move-lib64.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/kd4xwxjpjxi71jkm6ka0np72if9rm3y0-move-sbin.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/pag6l61paj1dc9sv15l7bm5c17xn5kyk-move-systemd-user-units.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/jivxp510zxakaaic7qkrb7v1dd2rdbw9-multiple-outputs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/ilaf1w22bxi6jsi45alhmvvdgy4ly3zs-patch-shebangs.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/cickvswrvann041nqxb0rxilc46svw1n-prune-libtool-files.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/xyff06pkhki3qy1ls77w10s0v79c9il0-reproducible-builds.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/gps9qrh99j7g02840wv5x78ykmz30byp-strip.sh
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/kp2j7yn0wzwq5piy494r54dafrh83s6s-gcc-wrapper-13.3.0
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42
calling 'envBuildHostHook' function hook 'addPythonPath' /nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42
calling 'envBuildHostHook' function hook 'sysconfigdataHook' /nix/store/9rz99vibv1782dxjkwvxr29s7f2f86wl-binutils-wrapper-2.42
calling 'envHostTargetHook' function hook 'ccWrapper_addCVars' /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4
calling 'envHostTargetHook' function hook 'bintoolsWrapper_addLDVars' /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4
calling 'envHostTargetHook' function hook 'addPythonPath' /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4
calling 'envHostTargetHook' function hook 'sysconfigdataHook' /nix/store/z7xxy35k7620hs6fn6la5fg2lgklv72l-python3-3.12.4
@nix { "action": "setPhase", "phase": "unpackPhase" }
Running phase: unpackPhase
unpacking source archive /nix/store/v2s1bqa86bdg8aqagilfn9jvzpw2a4qc-source
calling 'unpackCmd' function hook '_defaultUnpack' /nix/store/v2s1bqa86bdg8aqagilfn9jvzpw2a4qc-source
source root is source
calling 'postUnpack' function hook '_ensureNewerSources'
calling 'postUnpack' function hook '_updateSourceDateEpochFromSourceRoot'
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/setup.py
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: patchPhase
applying patch /nix/store/4gpa4f1jwbfcpfn0x34kvh823g4if6ng-skip-asyncore-python-3.12.patch
patching file python3/pyinotify.py
Reversed (or previously applied) patch detected!  Assume -R? [n] 
Apply anyway? [n] 
Skipping patch.
2 out of 2 hunks ignored -- saving rejects to file python3/pyinotify.py.rej
```

### Additional context

The package is needed by https://github.com/AdnanHodzic/auto-cpufreq


### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.9, NixOS, 24.11 (Vicuna), 24.11.20240712.7e7c39e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.0pre20240709_142e566a`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/qmh8bas1qni03drm0lnjas2azh7h87cn-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/328374
