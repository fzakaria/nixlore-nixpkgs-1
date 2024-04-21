From: "cu1ch3n" <cu1ch3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: spamassassin
Date: Sun, 21 Apr 2024 07:20:57 +0000
Message-ID: <305683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305683
X-GitHub-Login: cu1ch3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `spamassassin`

### Build log

https://hydra.nixos.org/build/256582245

```
building '/nix/store/34m540jmgxcbqvfsilwix18z9jsmjnwh-perl5.38.2-SpamAssassin-4.0.0.drv'...
error: builder for '/nix/store/34m540jmgxcbqvfsilwix18z9jsmjnwh-perl5.38.2-SpamAssassin-4.0.0.drv' failed with exit code 2;
       last 10 log lines:
       >
       > Test Summary Report
       > -------------------
       > t/dnsbl_subtests.t              (Wstat: 7424 (exited 29) Tests: 46 Failed: 29)
       >   Failed tests:  2-9, 17-25, 31-42
       >   Non-zero exit status: 29
       > Files=209, Tests=3643, 328 wallclock secs ( 1.59 usr  0.42 sys + 191.81 cusr 149.36 csys = 343.18 CPU)
       > Result: FAIL
       > Failed 1/209 test programs. 29/3643 subtests failed.
       > make: *** [Makefile:1493: test_dynamic] Error 255
       For full logs, run 'nix log /nix/store/34m540jmgxcbqvfsilwix18z9jsmjnwh-perl5.38.2-SpamAssassin-4.0.0.drv'.
```

### Notify maintainers

@qknight @alyssais 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[chen@nixbook:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.6, NixOS, 24.05 (Uakari), 24.05.20240419.5c24cf2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/3kwj19dbdfxnjbcns4hw307ylhz3wgrm-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305683
