From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump cachix/install-nix-action from 26 to 27
Date: Mon, 20 May 2024 12:01:34 +0000
Message-ID: <313109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313109
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 26 to 27.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
<h2>v27</h2>
<h2>What's Changed</h2>

- Enable `always-allow-substitutes` by default by `@​sandydoo` <https://github.com/sandydoo> in cachix/install-nix-action#207 <https://redirect.github.com/cachix/install-nix-action/pull/207>
- nix: 2.20.5 -&gt; 2.22.1 by `@​kashw2` <https://github.com/kashw2> in cachix/install-nix-action#206 <https://redirect.github.com/cachix/install-nix-action/pull/206>
- ci: fix tests by `@​sandydoo` <https://github.com/sandydoo> in cachix/install-nix-action#208 <https://redirect.github.com/cachix/install-nix-action/pull/208>

<h2>New Contributors</h2>

- `@​kashw2` <https://github.com/kashw2> made their first contribution in cachix/install-nix-action#206 <https://redirect.github.com/cachix/install-nix-action/pull/206>

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v26...V27 <https://github.com/cachix/install-nix-action/compare/v26...V27>
</blockquote>

Commits

- `ba0dd84` <https://github.com/cachix/install-nix-action/commit/ba0dd844c9180cbf77aa72a116d6fbc515d0e87b> Merge pull request #208 <https://redirect.github.com/cachix/install-nix-action/issues/208> from cachix/fix-macos-tests
- `d9660bf` <https://github.com/cachix/install-nix-action/commit/d9660bf088514a2ede4707708ba35de0a1b69a3d> ci: updated pinned installer
- `1e14eb0` <https://github.com/cachix/install-nix-action/commit/1e14eb01bfd97127cae3cc76eddb538ed44af120> Merge pull request #206 <https://redirect.github.com/cachix/install-nix-action/issues/206> from kashw2/nix-update
- `6060e02` <https://github.com/cachix/install-nix-action/commit/6060e02b1f9cb669240905a2db3fa1d327692d44> 2.22.1
- `262815e` <https://github.com/cachix/install-nix-action/commit/262815eb715530d99d468e099f9c53a1d7557fda> Merge pull request #207 <https://redirect.github.com/cachix/install-nix-action/issues/207> from cachix/always-allow-substitutes
- `5dce380` <https://github.com/cachix/install-nix-action/commit/5dce380a8bcabd02812ffac2471c6a4f5a470c7c> Update README with more installer differences
- `2f46901` <https://github.com/cachix/install-nix-action/commit/2f469017fc567f1b7fe6d1d7c21021c02ad55105> ci: update nixpkgs channel
- `529d659` <https://github.com/cachix/install-nix-action/commit/529d65921746c2b43d8a8a0458544a4a51f6ddc3> ci: add aarch64-darwin tests where possible
- `d6c2f5b` <https://github.com/cachix/install-nix-action/commit/d6c2f5b78803207e177e2f3d3d2d2899df69c6f2> ci: switch to macos-13
- `01dba9f` <https://github.com/cachix/install-nix-action/commit/01dba9f77095b5f03102533169760a81c51f2205> Update README
- Additional commits viewable in compare view <https://github.com/cachix/install-nix-action/compare/8887e596b4ee1134dae06b98d573bd674693f47c...ba0dd844c9180cbf77aa72a116d6fbc515d0e87b>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/install-nix-action&package-manager=github_actions&previous-version=26&new-version=27)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

You can trigger a rebase of this PR by commenting `@dependabot rebase`.

[//]: # (dependabot-automerge-start)
[//]: # (dependabot-automerge-end)

---

Dependabot commands and options
You can trigger Dependabot actions by commenting on this PR:
- `@dependabot rebase` will rebase this PR
- `@dependabot recreate` will recreate this PR, overwriting any edits that have been made to it
- `@dependabot merge` will merge this PR after your CI passes on it
- `@dependabot squash and merge` will squash and merge this PR after your CI passes on it
- `@dependabot cancel merge` will cancel a previously requested merge and block automerging
- `@dependabot reopen` will reopen this PR if it is closed
- `@dependabot close` will close this PR and stop Dependabot recreating it. You can achieve the same result by closing it manually
- `@dependabot show <dependency name> ignore conditions` will show all of the ignore conditions of the specified dependency
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

> **Note**
> Automatic rebases have been disabled on this pull request as it has been open for over 30 days.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/313109
base-commit: dbb6ecc6535eb0295e167643fa2e3244d98cdde0
