From: "jezcope" <jezcope@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: samsung-unified-linux-driver
Date: Wed, 31 Jan 2024 09:43:38 +0000
Message-ID: <285237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285237
X-GitHub-Login: jezcope
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix build github:nixos/nixpkgs/nixos-unstable#samsung-unified-linux-driver`

### Build log
```
trying http://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-4.01.17.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0     0      0      0 --:--:-- -->
curl: (7) Failed to connect to www.bchemnet.com port 80 after 164 ms: Couldn't connect to server
error: cannot download UnifiedLinuxDriver-4.01.17.tar.gz from any mirror
```
### Additional context

Looks like the site where this was hosted has gone offline. I was getting a different error yesterday, a server error stating that the account had gone over quota, but now www.bchemnet.com is refusing all connections.

The file is still available on the Wayback Machine at <https://web.archive.org/web/20230427084635/http://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-4.01.17.tar.gz>.

### Notify maintainers

@jokogr

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 24.05 (Uakari), 24.05.20240127.c002c6a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.3`
 - channels(jez): `""`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/store/0g53xyh39z3y90p4d8r341wbqyjy1zhl-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285237
