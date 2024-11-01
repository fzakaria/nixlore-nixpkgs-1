From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dnsenum: Can't locate Net/IP.pm in @INC
Date: Fri, 01 Nov 2024 13:45:54 +0000
Message-ID: <352876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/352876
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The perl package Net/IP.pm seems to be missing from the package dnsenum.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install dnsenum
2. run dnsenum with any parameter or no parameters at all
3. get the error:
```bash
Can't locate Net/IP.pm in @INC (you may need to install the Net::IP module) (@INC entries checked: /nix/store/mnnp3qlmkwgzl3lbnz7qlaqddwjjwa7v-perl-5.40.0/lib/perl5/site_perl/5.40.0/x86_64-linux-thread-multi /nix/store/mnnp3qlmkwgzl3lbnz7qlaqddwjjwa7v-perl-5.40.0/lib/perl5/site_perl/5.40.0 /nix/store/mnnp3qlmkwgzl3lbnz7qlaqddwjjwa7v-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi /nix/store/mnnp3qlmkwgzl3lbnz7qlaqddwjjwa7v-perl-5.40.0/lib/perl5/5.40.0) at /run/current-system/sw/bin/dnsenum line 55.
BEGIN failed--compilation aborted at /run/current-system/sw/bin/dnsenum line 55.
```
### Expected behavior
dnsenum should be able to import the perl module `Net/IP.pm` without issues.

### Notify maintainers
@c0bw3b

### Metadata
```bash
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, Red Flake, rolling, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/m68ikm8045fj7ys7qvgr608z9l70hh1k-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/352876
