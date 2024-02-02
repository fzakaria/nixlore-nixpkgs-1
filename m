From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Instructions for running a Synapse server are wrong
Date: Fri, 02 Feb 2024 02:08:51 +0000
Message-ID: <285688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285688
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The NixOS manual offers a way to run a Synapse server, but it gets wrong the PostgreSQL database setup.

It uses an initial script, but this means that you need to run PGSQL for the first time, which does not happen on an existing system.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have a system with pre-existing services using PostgreSQL.
2. Deploy a Synapse server.

### Expected behavior

Success.

### Additional context

Recommended fix: use a `preStart` to perform the convergence properly, or work with PostgreSQL maintainers to find a suitable solution.

### Notify maintainers

@Ma27 @fadenb @mguentner @Ralith @dali99 @sumnerevans @NickCao (package maintainers)

I had to do https://github.com/NixOS/nixpkgs/pull/285687 to find you :P.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/285688
