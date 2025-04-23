From: "lukas-mertens" <lukas-mertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_nexus_3.70.1-02_=E2=86=92_3.79.1-04?=
Date: Wed, 23 Apr 2025 19:31:31 +0000
Message-ID: <401210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401210
X-GitHub-Login: lukas-mertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Package name

nexus

### Upstream version

3.79.1-04

### Nixpkgs version

3.70.1-02

### Changelog

https://help.sonatype.com/en/release-notes.html

### Additional context

This is a security relevant update! Nexus 3.78 and 3.77 resolved a number of significant security vulnerabilities:

![Image](https://github.com/user-attachments/assets/427fa8ad-5ad5-482a-b0c8-438a7c6ba659)

I already started with the update process, but I am currently running into the following problem:
https://github.com/sonatype/nexus-public/issues/632

Maybe someone else can help with debugging / see where I am doing something wrong.

Note: Nexus migrated away from install4j to spring so the packaging process seems to be different. I tried to adapt everything as good as I could, but I don't have much experience with packaging spring boot applications. Maybe someone else has?

### Notify maintainers

@aespinosa @ironpinguin @luftmensch-luftmensch @zaninime

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/401210
