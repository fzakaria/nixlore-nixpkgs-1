From: "jeltsch" <jeltsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: NixOS manual
Date: Fri, 17 Jan 2025 20:49:04 +0000
Message-ID: <374634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374634
X-GitHub-Login: jeltsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

I have the impression that neither the installation systems nor the installed systems work with Secure Boot switched on, but it seems that the manual nowhere mentions this. I think that this is essential information, which should definitely be provided. I myself, for example, switch off Secure Boot only when there is a clear reason to do so, but after studying the relevant parts of the manual and discussing on Discourse I still have no explicit statement like “Yes, NixOS doesn’t work with Secure Boot, and you have to switch off Secure Boot in order to use NixOS”.

**Meta remark:** The template for filing documentation-related issues asks for providing a package name, which doesn’t make sense in the case of the NixOS manual, at least not to me. It would be good to say what to put into the title instead of a package name.

### Proposed solution

```markdown

```

### Notify maintainers

Well, the NixOS manual doesn’t seem to mention concrete maintainers. So whom to tag here? This is something that should be made clear in the manual and also here on GitHub probably. In lack of a better solution, I’m just tagging here some of the people who are prominently listed as contributors on the GitHub home page of this project: @fabaff, @SuperSandro2000, @NickCao, @mweinelt, @wegank, @peti, @edolstra.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/374634
