From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump peter-evans/create-pull-request from 7.0.1 to 7.0.3
Date: Mon, 16 Sep 2024 11:06:41 +0000
Message-ID: <342273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342273
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [peter-evans/create-pull-request](https://github.com/peter-evans/create-pull-request) from 7.0.1 to 7.0.3.

Release notes
*Sourced from peter-evans/create-pull-request's releases <https://github.com/peter-evans/create-pull-request/releases>.*
<blockquote>
<h2>Create Pull Request v7.0.3</h2>
⚙️ Fixes an issue with commit signing where commit SHAs have variable lengths when abbreviated.
<h2>What's Changed</h2>

- fix: disable abbreviated commit shas in diff by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#3337 <https://redirect.github.com/peter-evans/create-pull-request/pull/3337>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v7.0.2...v7.0.3 <https://github.com/peter-evans/create-pull-request/compare/v7.0.2...v7.0.3>
<h2>Create Pull Request v7.0.2</h2>
⚙️ Fixes an issue with commit signing when a change was detected as being a rename or copy.
<h2>What's Changed</h2>

- build(deps-dev): bump `@​types/node` from 18.19.48 to 18.19.50 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3320 <https://redirect.github.com/peter-evans/create-pull-request/pull/3320>
- build(deps-dev): bump typescript from 5.5.4 to 5.6.2 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3319 <https://redirect.github.com/peter-evans/create-pull-request/pull/3319>
- fix: disable diff detection for renames and copies by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#3330 <https://redirect.github.com/peter-evans/create-pull-request/pull/3330>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v7.0.1...v7.0.2 <https://github.com/peter-evans/create-pull-request/compare/v7.0.1...v7.0.2>
</blockquote>

Commits

- `6cd32fd` <https://github.com/peter-evans/create-pull-request/commit/6cd32fd93684475c31847837f87bb135d40a2b79> fix: disable abbreviated commit shas in diff (#3337 <https://redirect.github.com/peter-evans/create-pull-request/issues/3337>)
- `d121e62` <https://github.com/peter-evans/create-pull-request/commit/d121e62763d8cc35b5fb1710e887d6e69a52d3a4> fix: disable diff detection for renames and copies (#3330 <https://redirect.github.com/peter-evans/create-pull-request/issues/3330>)
- `f4d66f4` <https://github.com/peter-evans/create-pull-request/commit/f4d66f4d5a5a7e65a185463192800c32d296ac6d> build(deps-dev): bump typescript from 5.5.4 to 5.6.2 (#3319 <https://redirect.github.com/peter-evans/create-pull-request/issues/3319>)
- `488c869` <https://github.com/peter-evans/create-pull-request/commit/488c869d17c8a5cb8a2f0a09471ed82c1d2a084f> build(deps-dev): bump `@​types/node` from 18.19.48 to 18.19.50 (#3320 <https://redirect.github.com/peter-evans/create-pull-request/issues/3320>)
- `5354f85` <https://github.com/peter-evans/create-pull-request/commit/5354f85616108575685a73a0ddd2f67c26a441c3> docs: update readme
- See full diff in compare view <https://github.com/peter-evans/create-pull-request/compare/8867c4aba1b742c39f8d0ba35429c2dfa4b6cb20...6cd32fd93684475c31847837f87bb135d40a2b79>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=peter-evans/create-pull-request&package-manager=github_actions&previous-version=7.0.1&new-version=7.0.3)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/342273
base-commit: 8c9630d265fa4665bd2ad86e39eadcb930470544
