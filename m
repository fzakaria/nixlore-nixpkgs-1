From: "0n-s" <0n-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: git-annex uses `/bin/git-annex` path in desktop files
Date: Wed, 07 Aug 2024 05:07:03 +0000
Message-ID: <332904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332904
X-GitHub-Login: 0n-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`/etc/xdg/autostart/git-annex.desktop` & `/share/applications/git-annex.desktop` contain a wrong path to the git-annex binary.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Inspect the 1st file path mentioned above
2. One can see: `Exec=/bin/git-annex assistant --autostart`

### Expected behavior
The desktop files should contain the real path to the git-annex binary.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@peti
@roosemberth

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.01 MiB download, 0.05 MiB unpacked):
  /nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux
copying path '/nix/store/1r32fki5z5ivgaikgh8pq0r6vz3b0jpj-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.3, NixOS, 24.11 (Vicuna), 24.11pre662544.cb9a96f23c49`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332904
