From: "brbsleepy" <brbsleepy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: go-migrate 4.18.3 always panics
Date: Fri, 30 May 2025 01:13:58 +0000
Message-ID: <412215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412215
X-GitHub-Login: brbsleepy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

go-migrate

### Version in unstable

4.18.3

### Version in stable

4.18.1

### Reasoning for backport

Hello! This is my first github issue, my sincere apologies if I've not done it correctly.

go-migrate on the unstable and 25.05 branches is on version 4.18.3 and panics when its run (i ran migrate --help to test)

go-migrate on 24.11 is version 4.18.1 and working well.

This request is mostly to notify the maintainers. I'm not sure if the correct action is to backport to the last stable version or some other fix.

### Notify maintainers

@offlinehacker 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/412215
