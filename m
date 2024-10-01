From: "amalgame21" <amalgame21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impossible to pass signal account UUID using environment variable to `mollysocket` module
Date: Tue, 01 Oct 2024 20:14:53 +0000
Message-ID: <345768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345768
X-GitHub-Login: amalgame21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Impossible to pass signal account UUID using environment variable to `mollysocket`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `echo "MOLLY_ALLOWED_UUIDS=['uuid-of-signal-account']" > /run/secret/mollysocket`
2. set `environmentFile = /run/secret/mollysocket` in mollysocket
3. error message in journal: `Config parse error: invalid type: found string "['uuid-of-signal-account']", expected a sequence for key "ALLOWED_UUIDS" in 'MOLLY_' environment variable(s)`

### Expected behavior
mollysocket accept the environment variable

### Notify maintainers
@dotlambda

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-linux"`
 - host os: `Linux 6.1.63, NixOS, 24.05 (Uakari), 24.05.20240930.1719f27`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.6`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/345768
