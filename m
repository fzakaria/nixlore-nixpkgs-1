From: "adam-tj" <adam-tj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: trguing
Date: Sat, 01 Feb 2025 04:49:36 +0000
Message-ID: <378444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378444
X-GitHub-Login: adam-tj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the package

TrguiNG is an app that allows you to control the Transmission bit torrent client remotely.
While there are other similar apps available in nixpkgs this one has a few differentiating features
(per their GitHub) such as:

- Multi tabbed interface for concurrent server connections (native app only)
- Torrent creation with fast multi threaded hashing (native app only)
- Powerful torrent filtering options
- Latest transmission features support: labels, bandwidth groups, sequential download
- Dark and white theme

### Upstream homepage

https://github.com/openscopeproject/TrguiNG

### Source URL

https://github.com/openscopeproject/TrguiNG/releases

### License

AGPL-3.0 license

### Platforms

x86_64-linux, aarch64-linux, x86_64-darwin, aarch64-darwin

### Additional context

Here are some screenshots for your viewing pleasure: https://github.com/openscopeproject/TrguiNG/wiki
This is in my opinion the best client for Transmission. It's much easier to navigate, especially if one uses more
than one server and in my experience it's the only one which doesn't make the client unusable if Transmission
is under heavy load.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/378444
