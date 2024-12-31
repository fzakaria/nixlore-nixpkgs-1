From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/osquery: Fails to start
Date: Tue, 31 Dec 2024 20:00:13 +0000
Message-ID: <369765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369765
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The osquery service fails to start

## Steps To Reproduce

Steps to reproduce the behavior:
```
services.osquery.enable = true;
```
```
Dec 31 20:59:43 framework osqueryd[146987]: osqueryd started [version=5.14.1]
Dec 31 20:59:43 framework osqueryd[146989]: E1231 20:59:43.672830 146989 init.cpp:714] An error occurred during extension manager startup: Extension socket directory missing: /var/osquery/osquery.em
Dec 31 20:59:43 framework osqueryd[146989]: E1231 20:59:43.673257 146989 shutdown.cpp:80] Cannot activate filesystem logger plugin: Could not create file: /var/log/osquery/osqueryd.results.log
Dec 31 20:59:43 framework osqueryd[146989]: Cannot activate filesystem logger plugin: Could not create file: /var/log/osquery/osqueryd.results.log
```
## Expected behavior

It starts

## Screenshots

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369765
