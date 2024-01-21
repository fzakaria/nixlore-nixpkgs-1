From: "simonhollingshead" <simonhollingshead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nsncd: Unclear why still being built from a fork
Date: Sun, 21 Jan 2024 05:07:02 +0000
Message-ID: <282485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282485
X-GitHub-Login: simonhollingshead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

pkgs/os-specific/linux/nsncd/default.nix claims

```
  # https://github.com/twosigma/nsncd/pull/71 has not been upstreamed
  # to twosigma/nsncd yet. Using the nix-community fork in the
  # meantime.
```

The specified pull request was actually merged two-and-a-half months ago.

https://github.com/nix-community/nsncd also hasn't been synced against the upstream for three months, and is now 42 commits behind upstream.

### Expected behavior

Either:

 - nsncd is being built from the upstream again and the fork is marked as deprecated in some way, or
 - the comment in `default.nix` is updated to give a different condition that is being waited for, or
 - the comment in `default.nix` is removed and the fork is officially considered the upstream

### Notify maintainers

@flokli  @picnoir 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282485
