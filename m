From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: stalwart-mail
Date: Mon, 24 Jun 2024 08:00:38 +0000
Message-ID: <322125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322125
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build stalwart-mail

### Build log
```
[...]
   Compiling indicatif v0.17.8
   Compiling rpassword v7.3.1
   Compiling clap v4.5.7
   Compiling pop3 v0.8.2 (/build/source/crates/pop3)
   Compiling managesieve v0.8.2 (/build/source/crates/managesieve)
   Compiling human-size v0.4.3
   Compiling tests v0.1.0 (/build/source/tests)
   Compiling stalwart-cli v0.8.2 (/build/source/crates/cli)
   Compiling mail-server v0.8.2 (/build/source/crates/main)
thread 'main' panicked at cargo-auditable/src/rustc_wrapper.rs:101:39:
called `Option::unwrap()` on a `None` value
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: could not compile `mail-server` (bin "stalwart-mail")
```
### Additional context

Add any other context about the problem here.

### Notify maintainers

@happysalada @onny

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.31, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/qqwr649pc0qprc9lw2fmdsi1km6p7q2h-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/322125
