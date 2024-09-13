From: "ilovethensa" <ilovethensa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Transmission webui issues
Date: Fri, 13 Sep 2024 07:03:18 +0000
Message-ID: <341507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341507
X-GitHub-Login: ilovethensa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The webui doesnt work
```
Sep 13 06:52:43 ikaros transmission-daemon[4461]: [2024-09-13 06:52:43.351] ERR utils.cc:105 Couldn't read '/nix/store/jcrz6z11qvsggc9jmr1yk7d2jqxa6vwv-transmission-4.0.6/share/transmission/public_html/transmission-app.js.map': No such file or directory (2) (utils.cc:105)
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. install transmission

### Expected behavior
It works normally

### Metadata

```console
[tht@ikaros:~]$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.50, NixOS, 24.11 (Vicuna), 24.11.20240910.1355a0c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - nixpkgs: `/nix/store/qpg5mwsind2hy35b9vpk6mx4jimnypw0-source`
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341507
