From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package kanidm minor versions separately
Date: Tue, 05 Nov 2024 19:07:23 +0000
Message-ID: <353889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353889
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Similar to PostgreSQL, Kanidm has a manual upgrade process to move between minor versions (e.g. 1.3 -> 1.4), and can only upgrade one minor version at a time. Hence, upgrading NixOS packages might invariably break Kanidm (especially on NixOS unstable). It would be great to be able to pin Kanidm to a minor version (i.e. services.kanidm.package = kanidm_1_4) to be able to avoid breakage.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Update NixOS
2. Kanidm no longer starts because it was upgraded to a version that needs manual intervention

### Expected behavior
Like other databases, Kanidm should be explicitly pinned to a specific version to avoid this.

### Notify maintainers

@adamcstephens @Flakebi

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.11 (Vicuna), 24.11.20241103.b47af37`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/353889
