From: "johnbchron" <johnbchron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: tailwindcss v4.0
Date: Wed, 15 Jan 2025 10:04:00 +0000
Message-ID: <374004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374004
X-GitHub-Login: johnbchron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the package

I'd like to introduce a `tailwindcss4` alongside `tailwindcss`. It appears that it'll be a while before the v4.0 beta supersedes the current v3.4.17, but 4.0 has been fully usable for some time now.

The PR should only really require adding a `tailwindcss4` package as a copy of the existing `tailwindcss` package, and updating the version/hashes, AFAIK.

I'm making this issue to make sure the PR isn't going to be wasted work, before I make the PR myself.

Pinging existing `tailwindcss` maintainers: @adamcstephens 

### Upstream homepage

https://tailwindcss.com/docs/v4-beta

### Source URL

https://github.com/tailwindlabs/tailwindcss

### License

mit

### Platforms

x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin

### Additional context

_No response_

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28new%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%220.kind%3A+packaging+request%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### For this package's maintainers:


Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374004
