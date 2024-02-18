From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigate failing PR check (check-by-name)
Date: Sun, 18 Feb 2024 03:16:58 +0000
Message-ID: <289649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/289649
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
Any PR created after the merge of:
- https://github.com/NixOS/nixpkgs/pull/289522

Seems to fail PR checks.

Logs:
```bash
pkgs/test/nixpkgs-check-by-name/scripts/run-local.sh master
this path will be fetched (0.00 MiB download, 0.01 MiB unpacked):
  /nix/store/hks7d5aa2wcw0nbh67g0s7z3dq5vvxva-jq-1.7-dev                                         
copying path '/nix/store/hks7d5aa2wcw0nbh67g0s7z3dq5vvxva-jq-1.7-dev' from 'https://cache.nixos.org'...
Using HEAD commit 8bd36b1c91283672d04bb47f52a67476de0ef584
Creating Git worktree for the HEAD commit in /run/user/1000/tmp.iFFGOrvnqf/merged.. Done
Fetching base branch master to compare against.. 573cead3dd6f4ca10ed1bc7dc3589bc85e150ab5
Creating Git worktree for the base branch in /run/user/1000/tmp.iFFGOrvnqf/base.. Done
Merging base branch into the HEAD commit in /run/user/1000/tmp.iFFGOrvnqf/merged.. 8bd36b1c91283672d04bb47f52a67476de0ef584
Reading pinned nixpkgs-check-by-name revision from pinned-tool.json.. d934204a0f8d9198e1e4515dd6fec76a139c87f0
Creating Git worktree for the nixpkgs-check-by-name revision in /run/user/1000/tmp.iFFGOrvnqf/tool-nixpkgs.. Done
Building/fetching nixpkgs-check-by-name..
this path will be fetched (0.92 MiB download, 3.78 MiB unpacked):
  /nix/store/5fjdmbiziyp47gfc9kmfgvxdlzd6bba1-nixpkgs-check-by-name
copying path '/nix/store/5fjdmbiziyp47gfc9kmfgvxdlzd6bba1-nixpkgs-check-by-name' from 'https://cache.nixos.org'...
/nix/store/5fjdmbiziyp47gfc9kmfgvxdlzd6bba1-nixpkgs-check-by-name
Running nixpkgs-check-by-name..
pkgs.openobserve: This attribute is manually defined (most likely in pkgs/top-level/all-packages.nix), which is only allowed if the definition is of the form `pkgs.callPackage pkgs/by-name/op/openobserve/packag
e.nix { ... }` with a non-empty second argument.
Validation failed, see above errors

```

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/289649
