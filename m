From: "mkoppmann" <mkoppmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module Request: nixos/matrix-authentication-service
Date: Sat, 25 Jan 2025 16:20:12 +0000
Message-ID: <376738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/376738
X-GitHub-Login: mkoppmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the proposed module

The Matrix project is [moving](https://areweoidcyet.com) to native OIDC authentication.
The current implementation for this is a separate service called [matrix-authentication-service](https://github.com/element-hq/matrix-authentication-service).

The new ElementX apps require a working MAS setup if password logins are disabled.

It would be great to have a module for this.

### Additional context

I have found module implementations in personal GitHub repositories:

- https://github.com/xanderio/dotfiles/blob/main/modules/matrix-authentication-service/default.nix
- https://github.com/SpyHoodle/server/blob/development/modules/matrix-authentication-service.nix

### Notify maintainers

@teutat3s

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this module does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+module+%28new%29%22) or in [NixOS Unstable](https://search.nixos.org/options?channel=unstable).
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+module+%28new%29%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/376738
