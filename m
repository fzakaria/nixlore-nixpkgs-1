From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing Documentation: GitHub Copilot
Date: Mon, 16 Jun 2025 22:07:02 +0000
Message-ID: <417369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417369
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the problem

Please add repository custom instructions for GitHub Copilot.

Currently, our repository is experiencing a growing backlog of pull requests (PRs), with new submissions increasing on a daily basis. Some PRs remain unreviewed for several weeks, creating a bottleneck that slows overall development progress. One effective way to alleviate this pressure is to better integrate and support GitHub Copilot in the review process.

Many of the incoming PRs involve routine or repetitive changes—such as removing unnecessary with lib statements for metadata cleanup or updating sha256 hashes to a more generic hash field. These types of modifications are relatively straightforward and occur frequently across the codebase. GitHub Copilot is particularly well-suited to handle such common patterns efficiently, helping to significantly reduce the manual review effort required for these types of PRs.

However, it's important to acknowledge that GitHub Copilot may make mistakes or misinterpret context when reviewing code. This is often due to the lack of custom configuration or project-specific documentation in the repository. By providing Copilot with clearly written contribution guidelines, code style rules, and other project-specific instructions, we can greatly improve its accuracy and reliability. With the right documentation in place, GitHub Copilot could potentially handle the majority of reviews for low-complexity changes, freeing up human reviewers to focus on more critical and complex code submissions.

Moreover, the documentation created to support Copilot in this capacity would not only benefit the tool itself but also serve as a valuable resource for new contributors, improving onboarding and consistency across the project.

### Proposed solution

```markdown

```

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/417369
