From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: input-leap: package should build with both Qt5 and Qt6, as allowed upstream.
Date: Wed, 25 Jun 2025 18:41:49 +0000
Message-ID: <419997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/419997
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

The Input Leap package should be buildable with either Qt 5 or Qt 6, depending on overrides. By default however, it should build on Qt 6. The Input Leap upstream CMakeLists.txt provides facilities for building with Qt 5.

### Steps to reproduce

N/A currently.

### Expected behaviour

The Input Leap Nixpkg should accept an override to allow building with Qt 5 or Qt 6.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

N/A.

### Notify maintainers

@KoviRobi @phryneas @Twey @shymega 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/419997
