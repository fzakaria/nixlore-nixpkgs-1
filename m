From: "sbancuz" <sbancuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pwntools ships full C compiler causing errors
Date: Tue, 24 Dec 2024 08:30:16 +0000
Message-ID: <367846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367846
X-GitHub-Login: sbancuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When using a simple program like `asm(shellcraft.sh())` to make a shellcode, the execution errors out due to a warning that gets treated like an error. This warning is because the pwntools just needs a stripped down C preprocessor, not a full cpp compiler. More details can be found in this [PR](https://github.com/Gallopsled/pwntools/pull/2508).

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5-200.fc41.x86_64, Fedora Linux, 41.20241223.0 (Kinoite), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/nix/store/73cnf2k7mji95fcflvay15pdw4skhhk5-source`

## Notify maintainers

cc @bennofs @kristoff3r @Pamplemousse

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367846
