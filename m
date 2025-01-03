From: "Noodlez1232" <Noodlez1232@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: am2rlauncher: The game no longer launches
Date: Fri, 03 Jan 2025 17:56:38 +0000
Message-ID: <370680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370680
X-GitHub-Login: Noodlez1232
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When attempting to run AM2R, the game doesn't run. Looks like it's probably due to OpenSSL support for 1.0.0 not being there (See the log for more details).

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix run nixpkgs#am2rlauncher`
2. go through full setup process
3. try and press play

## Expected behavior
Game runs and plays as normal

## Screenshots

## Additional context

Log file from AM2R
```
AM2RLauncher 2.3.0 log generated at 2025.01.03 09-47-21/home/nathaniel/.local/share/AM2RLauncher/Profiles/Community Updates (Latest)/.runner-unwrapped: /lib32/libcurl.so: version `OPENSSL_1.0.0' not found (required by /home/nathaniel/.local/share/AM2RLauncher/Profiles/Community Updates (Latest)/.runner-unwrapped)
/home/nathaniel/.local/share/AM2RLauncher/Profiles/Community Updates (Latest)/.runner-unwrapped: /lib32/libcurl.so: version `OPENSSL_1.0.0' not found (required by /home/nathaniel/.local/share/AM2RLauncher/Profiles/Community Updates (Latest)/.runner-unwrapped)
```
## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.7, NixOS, 25.05 (Warbler), 25.05.20241229.88195a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/store/8vz84mqgnm1gz5yk7hgnnb5gir5hjxas-source`
## Notify maintainers

@peeley

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370680
