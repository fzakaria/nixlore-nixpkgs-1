From: "idlip" <idlip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: niri
Date: Wed, 18 Jun 2025 15:38:50 +0000
Message-ID: <417894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417894
X-GitHub-Login: idlip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

Note: This is for inclusion of niri pkg documentation (`wiki/` directory from niri repo)

Following up conversation from here: https://github.com/YaLTeR/niri/discussions/1830#discussioncomment-13499765

pkgs.niri does not include any documentation. So I propose if we can include `wiki` docs into `pkgs.niri`
No need to include images directory to avoid increasing package size.

### Proposed solution

```markdown
Install niri documenation via default config and wiki.
As package spec say so, https://github.com/YaLTeR/niri/blob/ed14e8da8476d5fde27b14d1dde03256a2f6e11b/niri.spec.rpkg#L137
```

### Notify maintainers

@sodiboo @foo-dogsquared @getchoo 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/417894
