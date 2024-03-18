From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump peter-evans/create-pull-request from 6.0.1 to 6.0.2
Date: Mon, 18 Mar 2024 11:50:36 +0000
Message-ID: <296888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296888
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [peter-evans/create-pull-request](https://github.com/peter-evans/create-pull-request) from 6.0.1 to 6.0.2.

Release notes
*Sourced from peter-evans/create-pull-request's releases <https://github.com/peter-evans/create-pull-request/releases>.*
<blockquote>
<h2>Create Pull Request v6.0.2</h2>
⚡ Improves performance in some cases where the action rebases changes on to the specified `base`.
<h2>What's Changed</h2>

- build(deps-dev): bump eslint-plugin-github from 4.10.1 to 4.10.2 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2797 <https://redirect.github.com/peter-evans/create-pull-request/pull/2797>
- build(deps-dev): bump `@​types/node` from 18.19.18 to 18.19.21 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2798 <https://redirect.github.com/peter-evans/create-pull-request/pull/2798>
- build(deps-dev): bump `@​types/node` from 18.19.21 to 18.19.23 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2811 <https://redirect.github.com/peter-evans/create-pull-request/pull/2811>
- perf: shallow fetch the actual base when rebasing from working base by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#2816 <https://redirect.github.com/peter-evans/create-pull-request/pull/2816>

<h2>New Contributors</h2>

- `@​webmonarch` <https://github.com/webmonarch> made their first contribution in peter-evans/create-pull-request#2816 <https://redirect.github.com/peter-evans/create-pull-request/pull/2816>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v6.0.1...v6.0.2 <https://github.com/peter-evans/create-pull-request/compare/v6.0.1...v6.0.2>
</blockquote>

Commits

- `70a41ab` <https://github.com/peter-evans/create-pull-request/commit/70a41aba780001da0a30141984ae2a0c95d8704e> perf: shallow fetch the actual base when rebasing from working base (#2816 <https://redirect.github.com/peter-evans/create-pull-request/issues/2816>)
- `57a1014` <https://github.com/peter-evans/create-pull-request/commit/57a101480a00db37082a7c7d3348bf2075d3a6e8> build(deps-dev): bump `@​types/node` from 18.19.21 to 18.19.23 (#2811 <https://redirect.github.com/peter-evans/create-pull-request/issues/2811>)
- `b3a2c5d` <https://github.com/peter-evans/create-pull-request/commit/b3a2c5d525a1eb75e75c781e45a1bf3bfc23bdc6> build(deps-dev): bump `@​types/node` from 18.19.18 to 18.19.21 (#2798 <https://redirect.github.com/peter-evans/create-pull-request/issues/2798>)
- `02c7da5` <https://github.com/peter-evans/create-pull-request/commit/02c7da59e880d01b07e68afd0370a3399f08b42a> build(deps-dev): bump eslint-plugin-github from 4.10.1 to 4.10.2 (#2797 <https://redirect.github.com/peter-evans/create-pull-request/issues/2797>)
- `bac6da8` <https://github.com/peter-evans/create-pull-request/commit/bac6da8071ada152cce76cfbd24b54b7190ad799> docs: update description of delete-branch
- See full diff in compare view <https://github.com/peter-evans/create-pull-request/compare/a4f52f8033a6168103c2538976c07b467e8163bc...70a41aba780001da0a30141984ae2a0c95d8704e>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=peter-evans/create-pull-request&package-manager=github_actions&previous-version=6.0.1&new-version=6.0.2)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/296888
base-commit: fccb6b42c3cad4e664236de94b0f9a0ea22b1d6e
