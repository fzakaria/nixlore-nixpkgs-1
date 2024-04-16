From: "build2stone" <build2stone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Recoll GUI: cannot open query results
Date: Tue, 16 Apr 2024 08:30:44 +0000
Message-ID: <304490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304490
X-GitHub-Login: build2stone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to open a search result in the recoll GUI results in the following error being logged (and the file not opening):
```
:3:reslist.cpp:1030::ResList::onLinkClicked: bad URL [E1] (prefix [file:///]
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open recoll
2. Enter a query and search
3. Attempt to "Open" one of the results

### Expected behavior
I expected the file associated with the result to open in an external program.

### Additional context
This seems to have been introduced with the upgrade to 1.37.2 in 7278e451df90a7edc20550c536ed9f168b51d64f.
The previous commit does not exhibit this issue.

### Notify maintainers

@jcumming @ehmry

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.5, NixOS, 24.05 (Uakari), 24.05.20240410.1042fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(seggers): `"home-manager-22.05.tar.gz, nixos"`
 - channels(root): `"home-manager-22.05.tar.gz, nixos"`
 - nixpkgs: `/nix/store/r1g09wfd968168f6drdl7agfaf3msik4-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/304490
