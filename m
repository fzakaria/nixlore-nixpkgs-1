From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 3.0.2 to 3.1.0
Date: Mon, 26 Aug 2024 11:32:56 +0000
Message-ID: <337448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337448
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 3.0.2 to 3.1.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v3.1.0</h2>
<h2>What's Changed</h2>
This release adds a new input `source_pr_number` <https://github.com/korthout/backport-action?tab=readme-ov-file#source_pr_number> that allows you to specify the pull request to backport in your workflow. Previously, the action always determined the pull request from the event payload, limiting the action only to backport the pull request associated with the current workflow run. This new input can be helpful in workflows that prefer to be explicit, workflows that run on `workflow_dispatch` events, and complex workflows that require flexibility. Thanks for this great contribution `@​chancez` <https://github.com/chancez>!

- Add `source_pr_number` input by `@​chancez` <https://github.com/chancez> in korthout/backport-action#434 <https://redirect.github.com/korthout/backport-action/pull/434>

<h2>New Contributors</h2>

- `@​chancez` <https://github.com/chancez> made their first contribution in korthout/backport-action#434 <https://redirect.github.com/korthout/backport-action/pull/434>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v3.0.2...v3.1.0 <https://github.com/korthout/backport-action/compare/v3.0.2...v3.1.0>
</blockquote>

Commits

- `be567af` <https://github.com/korthout/backport-action/commit/be567af183754f6a5d831ae90f648954763f17f5> dist: release 3.1.0
- `6610ffe` <https://github.com/korthout/backport-action/commit/6610ffe360c5f1ad2579fd6e20e109d3867bdbc1> Merge pull request #434 <https://redirect.github.com/korthout/backport-action/issues/434> from chancez/pr/chancez/workflow_dispatch_support
- `bb1878b` <https://github.com/korthout/backport-action/commit/bb1878b640ecfbaf144bb8377facfd5d19b2aef2> docs: add source_pr_number description
- `0fe1534` <https://github.com/korthout/backport-action/commit/0fe1534efba805b0257f406859194fff6fbcaf2e> Merge pull request #431 <https://redirect.github.com/korthout/backport-action/issues/431> from korthout/dependabot/npm_and_yarn/prettier-3.3.3
- `f525c01` <https://github.com/korthout/backport-action/commit/f525c01da5d9816321987457b4cc359a6ace6e9b> dist: build new version
- `0000171` <https://github.com/korthout/backport-action/commit/0000171ebd913048b5a8e4b549c0e3ce6216c54e> refactor: remove unused github method
- `0dd861c` <https://github.com/korthout/backport-action/commit/0dd861ca0953c717c6c16b678aff856df2c022c2> dist: build new version
- `cacb018` <https://github.com/korthout/backport-action/commit/cacb018cadfcb8fc4e8842a0ca0a94e1d72d634a> feat: remove event type restriction
- `a5011fa` <https://github.com/korthout/backport-action/commit/a5011faa5982b0c11824d40f38ad97aa700b813b> docs: clarify source_pr_number input behavior
- `f6b4356` <https://github.com/korthout/backport-action/commit/f6b43564e08deec87dcc77041cc8d8eeec288107> docs: sort inputs alphabetically
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/bd410d37cdcae80be6d969823ff5a225fe5c833f...be567af183754f6a5d831ae90f648954763f17f5>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=3.0.2&new-version=3.1.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/337448
base-commit: db4be47741e7493dbf145d22167a0a9d61659e63
