From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 2.1.0 to 2.1.1
Date: Mon, 13 Nov 2023 11:58:36 +0000
Message-ID: <267201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267201
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 2.1.0 to 2.1.1.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v2.1.1</h2>
<h2>What's Changed</h2>
This release fixes a small bug in the suggested steps to cherry-pick locally if backporting fails.

- Skip merge commits in suggestion by `@​korthout` <https://github.com/korthout> in korthout/backport-action#397 <https://redirect.github.com/korthout/backport-action/pull/397>

<h2>Updated Dependencies</h2>

- build(deps): bump `@​types/dedent` from 0.7.1 to 0.7.2 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#396 <https://redirect.github.com/korthout/backport-action/pull/396>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v2.1.0...v2.1.1 <https://github.com/korthout/backport-action/compare/v2.1.0...v2.1.1>
</blockquote>

Commits

- `08bafb3` <https://github.com/korthout/backport-action/commit/08bafb375e6e9a9a2b53a744b987e5d81a133191> dist: release 2.1.1
- `a13e378` <https://github.com/korthout/backport-action/commit/a13e3780ff1cf62c799a92507900d8b74a54f81e> dist: build new artifacts
- `487faf2` <https://github.com/korthout/backport-action/commit/487faf2ea79e95f689652f2e4e5336ecb7a049c8> Merge pull request #397 <https://redirect.github.com/korthout/backport-action/issues/397> from korthout/395-skip-merge-commits-in-suggestion
- `19a4042` <https://github.com/korthout/backport-action/commit/19a4042a81561b087a003ecd52439e6477cf2c7d> fix: suggest git switch over checkout
- `4fed997` <https://github.com/korthout/backport-action/commit/4fed99722ae85c403587c07d09e715f239cb8c55> fix: instruct to resolve conflicts
- `3e20570` <https://github.com/korthout/backport-action/commit/3e20570b16fb7d75e1a3f4c8fd3d12180ffb3542> fix: suggest to cherry-pick specific commits
- `bf66681` <https://github.com/korthout/backport-action/commit/bf666814a6a0fcf878dc56c0b88dcb6b1f10827e> refactor: remove unused error reasons
- `e45fafa` <https://github.com/korthout/backport-action/commit/e45fafaaa7167120b607176bb95b0e53b1068cbe> Merge pull request #396 <https://redirect.github.com/korthout/backport-action/issues/396> from korthout/dependabot/npm_and_yarn/types/dedent-0.7.2
- `494548a` <https://github.com/korthout/backport-action/commit/494548ac94accd069a36b030912957769deec029> build(deps): bump `@​types/dedent` from 0.7.1 to 0.7.2
- `57e8244` <https://github.com/korthout/backport-action/commit/57e82447a04a8100b7ef68d1df2742b61769b4fa> dist: release 2.2.0-SNAPSHOT
- See full diff in compare view <https://github.com/korthout/backport-action/compare/v2.1.0...v2.1.1>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=2.1.0&new-version=2.1.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

Dependabot will resolve any conflicts with this PR as long as you don't alter it yourself. You can also trigger a rebase manually by commenting `@dependabot rebase`.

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/267201
base-commit: c2419655330d7aedad6c77d7602b9be79be19835
