From: "boxofrox" <boxofrox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: direct links to tarballs from www.kernel.org are broken (e.g. keyutils-1.6.3.tar.gz)
Date: Sun, 05 May 2024 05:27:42 +0000
Message-ID: <309194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309194
X-GitHub-Login: boxofrox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I mistakenly ran a `nix build --offline` on one of my flakes today, which tried to build a bunch of packages (to be expected), but the process failed when keyutils failed to download it's source tarball from https://git.kernel.org/pub/scm/linux/kernel/git/dhowells/keyutils.git/snapshot/keyutils-1.6.3.tar.gz .

Attempts to visit the download link with a web browser complain that the archive format is unsupported.  I can only assume upstream reconfigured the snapshots in their cgit.

The obvious work-around is to remove the `--offline` and pull substitutions from the cache, but I figured we might want to find a working url for this package at some point.

### Expected behavior
I expected the source to download and build without error.

### Notify maintainers
None listed.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309194
