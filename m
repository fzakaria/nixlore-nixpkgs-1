From: "MartinLoeper" <MartinLoeper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: docker-slim: exec /opt/_slim/bin/slim-sensor: no such file or directory
Date: Tue, 07 Jan 2025 12:53:57 +0000
Message-ID: <371787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/371787
X-GitHub-Login: MartinLoeper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I run into the following error when doing a `slim build`: `exec /opt/_slim/bin/slim-sensor: no such file or directory`
see: https://github.com/slimtoolkit/slim/issues/742

## Steps To Reproduce

Steps to reproduce the behavior:

1. `nix shell nixpkgs\#docker-slim`
2. `slim build alpine `

## Expected behavior

A successful docker image slim build.

## Notify maintainers

@mbrgm @Br1ght0ne 

Could one of the maintainers explain how this was supposed to work when it was packaged?
We copy a nixified binary (with a loader pointing to a nix path) into a non-nix docker container.

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/371787
