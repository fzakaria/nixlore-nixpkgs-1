From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 3.1.0 to 3.2.0
Date: Mon, 24 Feb 2025 12:19:53 +0000
Message-ID: <384747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384747
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 3.1.0 to 3.2.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action 3.2.0</h2>
<h2>What's Changed</h2>
This release adds two new inputs: `add_labels` and `add_author_as_assignee`.
`add_labels` <https://github.com/korthout/backport-action?tab=readme-ov-file#add_labels> allows you to specify additional labels for the backport pull request. Thanks `@​chancez` <https://github.com/chancez> for the great contribution!

- Add support for statically setting labels on backport PRs by `@​chancez` <https://github.com/chancez> in korthout/backport-action#432 <https://redirect.github.com/korthout/backport-action/pull/432>
- Delimit `add_labels` using comma by `@​korthout` <https://github.com/korthout> in korthout/backport-action#454 <https://redirect.github.com/korthout/backport-action/pull/454>

`add_author_as_assignee` <https://github.com/korthout/backport-action?tab=readme-ov-file#add_author_as_assignee> allows you to control whether the action should set the author of the original pull request as an assignee on the backport pull request. Thanks `@​soooch` <https://github.com/soooch> for the great contribution!

- Add option to add original author as assignee by `@​soooch` <https://github.com/soooch> in korthout/backport-action#445 <https://redirect.github.com/korthout/backport-action/pull/445>

<h2>Updated Dependencies</h2>

- build(deps): bump `@​actions/core` from 1.10.1 to 1.11.1 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#439 <https://redirect.github.com/korthout/backport-action/pull/439>
- build(deps-dev): bump `@​vercel/ncc` from 0.38.1 to 0.38.3 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#440 <https://redirect.github.com/korthout/backport-action/pull/440>
- build(deps): bump cross-spawn from 7.0.3 to 7.0.6 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#441 <https://redirect.github.com/korthout/backport-action/pull/441>
- build(deps): bump undici from 5.28.4 to 5.28.5 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#446 <https://redirect.github.com/korthout/backport-action/pull/446>
- build(deps): bump `@​octokit/request-error` from 5.0.1 to 5.1.1 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#447 <https://redirect.github.com/korthout/backport-action/pull/447>
- build(deps): bump `@​octokit/plugin-paginate-rest` from 9.1.2 to 9.2.2 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#448 <https://redirect.github.com/korthout/backport-action/pull/448>
- build(deps): bump `@​octokit/request` from 8.1.4 to 8.4.1 by `@​dependabot` <https://github.com/dependabot> in korthout/backport-action#449 <https://redirect.github.com/korthout/backport-action/pull/449>
- Bump dev dependencies and ES target by `@​korthout` <https://github.com/korthout> in korthout/backport-action#453 <https://redirect.github.com/korthout/backport-action/pull/453>

<h2>New Contributors</h2>

- `@​soooch` <https://github.com/soooch> made their first contribution in korthout/backport-action#445 <https://redirect.github.com/korthout/backport-action/pull/445>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v3.1.0...v3.2.0 <https://github.com/korthout/backport-action/compare/v3.1.0...v3.2.0>
</blockquote>

Commits

- `436145e` <https://github.com/korthout/backport-action/commit/436145e922f9561fc5ea157ff406f21af2d6b363> dist: release 3.2.0
- `b57858d` <https://github.com/korthout/backport-action/commit/b57858db2449683c59f2575bc7583cab7cd3956c> dist: build new artifacts
- `29231d3` <https://github.com/korthout/backport-action/commit/29231d3aa29fa9508f19332035dccb67a404c4df> Merge pull request #454 <https://redirect.github.com/korthout/backport-action/issues/454> from korthout/korthout-comma-delimit-labels
- `488386f` <https://github.com/korthout/backport-action/commit/488386f5b20ebbdb0278d9e385c4ced889aa5c02> fix: delimit add_labels using comma
- `b237b4f` <https://github.com/korthout/backport-action/commit/b237b4f6ddb4025ed8e3a56576581533e22be74e> dist: build new artifacts
- `74fef49` <https://github.com/korthout/backport-action/commit/74fef49199985cedc1a43f931de2fae1b508aead> Merge pull request #453 <https://redirect.github.com/korthout/backport-action/issues/453> from korthout/korthout-update-deps
- `07dd0d6` <https://github.com/korthout/backport-action/commit/07dd0d67e379156ceda46d0b47d7c41aaebd9a8b> deps: bump prettier to 3.5.2
- `0f5131c` <https://github.com/korthout/backport-action/commit/0f5131ce3414691c953ef414d7fa4cb823841ff7> deps: bump `@​types/jest` to 29.5.14
- `fe476ea` <https://github.com/korthout/backport-action/commit/fe476eab0a6fb41cb0533ce604ffcc8c2ae1f5e8> deps: bump jest 29.7.0 and ts-jest 29.2.6
- `6359606` <https://github.com/korthout/backport-action/commit/63596066fb957575d612a15e2da3f0733dd1aca7> build: move to es2022 and ts 5.7.3
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/be567af183754f6a5d831ae90f648954763f17f5...436145e922f9561fc5ea157ff406f21af2d6b363>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=3.1.0&new-version=3.2.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/384747
base-commit: 8c2be6d6d8727ebf0c9fd41a8954048512146bab
