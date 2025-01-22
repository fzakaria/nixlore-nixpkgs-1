From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_pferd_3.6.0_=E2=86=92_3.8.1?=
Date: Wed, 22 Jan 2025 10:22:11 +0000
Message-ID: <375777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375777
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

pferd

### Version in unstable

3.7.0

### Version in stable

3.6.0

### Reasoning for backport

There are a few fixes which came with v3.7.0. I’m especially concerned with the fix from https://github.com/Garmelon/PFERD/commit/c54c3bcfa157631af1d55a210b60ad3bfc64f972 described as "Personal desktop/dashboard/favorites crawling". To me it seems a common pattern to use PFERD to just sync the Ilias desktop so it is easy to select & deselect courses without changing the PFERD config. This feature is broken in v3.6.0, but restored in v3.7.0.

I see no other breaking changes mentioned and 3.7.0 seems to work fine for me, through I definitely do not use most of the advanced features of PFERD (like rewriting course/file names).
See [release notes for v3.7.0](https://github.com/Garmelon/PFERD/releases/v3.7.0), which directly followed 3.6.0 ([all release notes](https://github.com/Garmelon/PFERD/releases)).

### Notify maintainers

@0xbe7a @x-zvf 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/375777
