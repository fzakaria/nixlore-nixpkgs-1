From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.perl540
Date: Tue, 15 Oct 2024 02:53:36 +0000
Message-ID: <348662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348662
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build pkgsLLVM.perl540

### Build log
```
Don't worry if any of the following aren't found...
I don't see ar out there, offhand.
I don't see bison out there, either.
I don't see byacc out there, either.
cpp is in /nix/store/1n6bqr2y3s54115ppx3b3pw1lzxlqf71-clang-18.1.8/bin/cpp.
I don't see csh out there, either.
date is in /nix/store/cqnb5spmpzvc32h16568s028frzvz8hs-coreutils-9.5/bin/date.
egrep is in /nix/store/hz0n7bgpmnkvd83kz7ahgd899yiwrvsa-gnugrep-3.11/bin/egrep.
I don't see gmake out there, either.
gzip is in /nix/store/zf7spazb812ddrhkw07b7d245rhpsc1d-gzip-1.13/bin/gzip.
I don't see less out there, either.
ln is in /nix/store/cqnb5spmpzvc32h16568s028frzvz8hs-coreutils-9.5/bin/ln.
make is in /nix/store/77mvb93h7g9479lq4myxz9zvvhcj2ckh-gnumake-4.4.1/bin/make.
I don't see more out there, either.
I don't see nm out there, either.
I don't see nroff out there, either.
I don't see perl out there, either.
I don't see pg out there, either.
test is in /nix/store/cqnb5spmpzvc32h16568s028frzvz8hs-coreutils-9.5/bin/test.
uname is in /nix/store/cqnb5spmpzvc32h16568s028frzvz8hs-coreutils-9.5/bin/uname.
I don't see zip out there, either.
Using the test built into your sh.

Checking compatibility between /nix/store/cqnb5spmpzvc32h16568s028frzvz8hs-coreutils-9.5/bin/echo and builtin echo (if any)...
They are compatible.  In fact, they may be identical.
The following message is sponsored by

  Dresden.pm<--The stars should be here.

Dear Perl user, system administrator or package
maintainer, the Perl community sends greetings to
you. Do you (emblematical) greet back [Y/n]? n


Symbolic links are supported.

Checking how to test for symbolic links...
You can test for symbolic links with 'test -h'.
Checking for cross-compile
No targethost for running compiler tests against defined, running locally

Good, your tr supports [:lower:] and [:upper:] to convert case.
Using [:upper:] and [:lower:] to convert case.
./UU/checkcc: line 10: cc: command not found
You need to find a working C compiler.
Either (purchase and) install the C compiler supplied by your OS vendor,
or for a free C compiler try http://gcc.gnu.org/
I cannot continue any further, aborting.
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@marcusramberg bumped perl which led me to finding this problem

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/348662
