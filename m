From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: build failure: zathura
Date: Thu, 14 Dec 2023 18:56:00 +0000
Message-ID: <274276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274276
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. on aarch64-darwin: `nix run github:nixos/nixpkgs/master#zathura`

### Build log

```shell
$ nix run github:nixos/nixpkgs/master#zathura
note: keeping build directory '/private/tmp/nix-build-girara-0.4.1.drv-1'
error: builder for '/nix/store/zic344f7zd96k8vnlxil42khzkcp7zw5-girara-0.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > Program msginit found: YES (/nix/store/jkp27cvkfzy264pgmwgry17rkyi50m3r-gettext-0.21.1/bin/msginit)
       > Program msgmerge found: YES (/nix/store/jkp27cvkfzy264pgmwgry17rkyi50m3r-gettext-0.21.1/bin/msgmerge)
       > Program xgettext found: YES (/nix/store/jkp27cvkfzy264pgmwgry17rkyi50m3r-gettext-0.21.1/bin/xgettext)
       > Program doxygen skipped: feature docs disabled
       > Run-time dependency check found: YES 0.15.2
       > Program xvfb-run found: NO
       >
       > tests/meson.build:48:9: ERROR: Program 'xvfb-run' not found or not executable
       >
       > A full log can be found at /private/tmp/nix-build-girara-0.4.1.drv-1/source/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/zic344f7zd96k8vnlxil42khzkcp7zw5-girara-0.4.1.drv'.
error: 1 dependencies of derivation '/nix/store/i5j7q10bw73v783yi71sqickcyn968hw-zathura-0.5.2.drv' failed to build
error: 2 dependencies of derivation '/nix/store/wlpc4vl8h6mynjwrx0kxhqbqh2gkciyz-zathura-cb-0.1.10.drv' failed to build
error: 2 dependencies of derivation '/nix/store/iqp4qkbkn2ci67h9m4dmdw4l38if57vg-zathura-djvu-0.2.9.drv' failed to build
error: 2 dependencies of derivation '/nix/store/s2nila4b56p9xyc62mvvvd1ri3ssamgl-zathura-pdf-poppler-0.3.1.drv' failed to build
error: 2 dependencies of derivation '/nix/store/vfqkkfz5f2lz5nvz3fdsfbmy3j0z7dyr-zathura-ps-0.2.7.drv' failed to build
error: 5 dependencies of derivation '/nix/store/qnikcd1lhd26v8jqlr1g380v6071dvha-zathura-with-plugins-0.5.2.drv' failed to build
```

### Notify maintainers

@grwlf @globin @TethysSvensson

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.3.0, macOS 14.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.19.2`
 - nixpkgs: `/nix/store/wk5dq7iwpd8yb4mnhb98k687kgdqachh-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274276
