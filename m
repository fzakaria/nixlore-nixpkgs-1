From: "jeltsch" <jeltsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: X / Wayland defaults for packaged DEs
Date: Fri, 17 Jan 2025 23:27:52 +0000
Message-ID: <374671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374671
X-GitHub-Login: jeltsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

The section of the NixOS manual on Wayland says, “While X11 […] is still the primary display technology on NixOS, Wayland support is steadily improving.” This suggests that installers will setup desktop environments using X instead of Wayland, at least by default, and that Wayland support is still not production-ready. However, at least the GNOME-based installation system seems to run with Wayland instead of X. Therefore, it seems that the above-quoted statement is not correct anymore and should be changed or dropped.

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
GitHub: https://github.com/NixOS/nixpkgs/issues/374671
