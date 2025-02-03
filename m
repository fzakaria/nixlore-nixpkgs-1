From: "nilscc" <nilscc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rs-git-fsmonitor: Package removed due to apparently "inactive" upstream.
Date: Mon, 03 Feb 2025 14:23:05 +0000
Message-ID: <379107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/379107
X-GitHub-Login: nilscc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

On master rs-git-fsmonitor has been removed due to apparently inactive upstream:

https://github.com/NixOS/nixpkgs/pull/376664

https://github.com/NixOS/nixpkgs/commits/master/pkgs/by-name/rs/rs-git-fsmonitor/package.nix

The tool however still works just fine after all this time and is the only viable Linux solution to the git-fsmonitor problem. Please add the package back, so my home-manager config works again!

### Steps to reproduce

Install e.g. via nix-shell (on master channel):

```
nix-shell -p rs-git-fsmonitor
```

### Expected behaviour

rs-git-fsmonitor should be available on master

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

_No response_

### Notify maintainers

@alyssais @donovanglover @ddogfoodd @NickCao all approved #376664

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
GitHub: https://github.com/NixOS/nixpkgs/issues/379107
