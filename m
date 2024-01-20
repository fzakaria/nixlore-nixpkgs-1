From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ibus-engines.mozc: 2.26.4660.102 -> 2.29.5268.102
Date: Sat, 20 Jan 2024 00:21:37 +0000
Message-ID: <282148.c1901407584@nixpkgs.nixlore.dev>
In-Reply-To: <282148@nixpkgs.nixlore.dev>
References: <282148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282148#issuecomment-1901407584
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build fails on aarch64-linux

lets wait to see what ofborg says

```
error: builder for '/nix/store/bdprlbn73s77gdgs7vj67yk8jsf6p0dm-ibus-mozc-2.29.5268.102.drv' failed with exit code 1;
       last 10 log lines:
       > Analyzing: target //:package (53 packages loaded, 302 targets configured)
       > Analyzing: target //:package (60 packages loaded, 302 targets configured)
       > Analyzing: target //:package (60 packages loaded, 302 targets configured)
       > Analyzing: target //:package (62 packages loaded, 330 targets configured)
       > ERROR: /build/source/src/renderer/qt/BUILD.bazel:77:12: no such target '@qt_linux//:libexec/moc': target 'libexec/moc' not declared in package '' defined by /build/output/external/qt_linux/BUILD.bazel (Tip: use `query "@qt_linux//:*"` to see all the targets in that package) and referenced by '//renderer/qt:moc_qt_server'
       > ERROR: Analysis of target '//:package' failed; build aborted:
       > INFO: Elapsed time: 50.344s
       > INFO: 0 processes.
       > FAILED: Build did NOT complete successfully (76 packages loaded, 338 targets configured)
       > 
       For full logs, run 'nix log /nix/store/bdprlbn73s77gdgs7vj67yk8jsf6p0dm-ibus-mozc-2.29.5268.102.drv'.
error: 1 dependencies of derivation '/nix/store/pwb7wpimd1nm1kw033ivdsqv9aqap4yp-emacs-mozc-20231026.1200.drv' failed to build
error: 1 dependencies of derivation '/nix/store/vkq89abp9xz5h97q3vc5sa50laxy7800-emacs-ac-mozc-20150227.1619.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pqcxvvg2d7mc00aq5005jc65ihw3rgps-emacs-mozc-cand-posframe-20200208.750.drv' failed to build
error: 1 dependencies of derivation '/nix/store/cqyjrr3nm21hbbi29fawfl9ggl8kyis2-emacs-mozc-im-20160412.22.drv' failed to build
error: 1 dependencies of derivation '/nix/store/fk5g6amj840ypn6hy2abr6p7imkc9yqp-emacs-mozc-popup-20150224.34.drv' failed to build
error: 1 dependencies of derivation '/nix/store/k80nhknrvp3m02g3q56bfjkjwpymz35f-emacs-mozc-temp-20160228.840.drv' failed to build
error: 7 dependencies of derivation '/nix/store/2plqh6680r15fcd1pfbspx2284f3vavm-review-shell.drv' failed to build

```
