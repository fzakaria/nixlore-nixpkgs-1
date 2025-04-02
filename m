From: "reivilibre" <reivilibre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: cadquery & cq-editor
Date: Wed, 02 Apr 2025 07:02:54 +0000
Message-ID: <395399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395399
X-GitHub-Login: reivilibre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the package

programmatic CAD tool (cadquery) with IDE-style GUI frontend (cq-editor)

### Upstream homepage

https://cadquery.readthedocs.io/

### Source URL

https://github.com/CadQuery/cadquery

### License

Apache2

### Platforms

x86_64-linux

### Additional context

See also:

- https://github.com/NixOS/nixpkgs/issues/222736#event-17082371767
- https://github.com/NixOS/nixpkgs/pull/66254

* seems quite tricky to package the new version — I have a failed attempt in #222734 which anyone is welcome to try and use.
* **There seems to be a flake available at https://github.com/marcus7070/cq-flake** — might be useful as a starting point and interim workaround. Hopefully anyone interested in trying this package will benefit from this mention.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/395399
