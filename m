From: "iynaix" <iynaix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minimal iso does not include git
Date: Sun, 07 Jul 2024 04:23:50 +0000
Message-ID: <325170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325170
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The nixos minimal iso doesn't include `git`, which causes `nixos-install` to fail when fetching a remote flake source or any `fetchgit`  calls within a configuration.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Boot minimal installation media
2. Proceed with standard installation steps until nixos-install
3. `nixos-install --flake github:user/repo#host` fails

### Expected behavior
`git` should be included in the minimal iso. For a distro that prides itself on being reproducible from text files, it feels like unnecessary friction having to `nix-shell` for something as basic and ubiquitous as git.

### Additional context
This has been brought up before in #78127, but was rejected [after a discussion in nixos-dev](https://logs.nix.samueldr.com/nixos-dev/2020-01-21#2991326). Maybe it's time to revisit this decision?

### Notify maintainers
N/A

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/325170
