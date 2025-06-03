From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: bind hardening not mentioned in Changelog
Date: Tue, 03 Jun 2025 09:31:32 +0000
Message-ID: <413541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413541
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

With 8e8d65e1cae39cb0421a46cc10be22cf36f04a6f, the bind service was hardened (yay). But that broke my (relatively) setup where bind is configured to act fully dynamically (i.e. even creating `/var/lib/bind` by itself). Luckily I had a NixOS test for catching that.

### Proposed solution

```markdown
Mention the hardening of bind in the NixOS 25.05 Changelog, esp. for bind as it could be configured fully dynamically.
```

### Notify maintainers

There is no module maintainer mentioned in https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/networking/bind.nix, so I tag the author of the commit

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this request is not already implemented in the latest [NixOS](https://nixos.org/manual/nixos/unstable/) or [Nixpkgs](https://nixos.org/manual/nixpkgs/unstable/) manuals.
- [x] I assert that this is not a [duplicate of an existing documentation issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413541
