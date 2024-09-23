From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump peter-evans/create-pull-request from 7.0.3 to 7.0.5
Date: Mon, 23 Sep 2024 11:37:49 +0000
Message-ID: <343943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343943
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [peter-evans/create-pull-request](https://github.com/peter-evans/create-pull-request) from 7.0.3 to 7.0.5.

Release notes
*Sourced from peter-evans/create-pull-request's releases <https://github.com/peter-evans/create-pull-request/releases>.*
<blockquote>
<h2>Create Pull Request v7.0.5</h2>
⚙️ Fixes an issue with commit signing to allow it to support symlinks
<h2>What's Changed</h2>

- fix: support symlinks when commit signing by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#3359 <https://redirect.github.com/peter-evans/create-pull-request/pull/3359>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v7.0.4...v7.0.5 <https://github.com/peter-evans/create-pull-request/compare/v7.0.4...v7.0.5>
<h2>Create Pull Request v7.0.4</h2>
⚙️ Fixes an issue with commit signing to allow it to support submodules
<h2>What's Changed</h2>

- docs: correct suggestion for bot setup by `@​henryiii` <https://github.com/henryiii> in peter-evans/create-pull-request#3342 <https://redirect.github.com/peter-evans/create-pull-request/pull/3342>
- build(deps-dev): bump `@​types/jest` from 29.5.12 to 29.5.13 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3343 <https://redirect.github.com/peter-evans/create-pull-request/pull/3343>
- build(deps-dev): bump eslint from 8.57.0 to 8.57.1 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3344 <https://redirect.github.com/peter-evans/create-pull-request/pull/3344>
- fix: support submodules when commit signing by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#3354 <https://redirect.github.com/peter-evans/create-pull-request/pull/3354>

<h2>New Contributors</h2>

- `@​henryiii` <https://github.com/henryiii> made their first contribution in peter-evans/create-pull-request#3342 <https://redirect.github.com/peter-evans/create-pull-request/pull/3342>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v7.0.3...v7.0.4 <https://github.com/peter-evans/create-pull-request/compare/v7.0.3...v7.0.4>
</blockquote>

Commits

- `5e91468` <https://github.com/peter-evans/create-pull-request/commit/5e914681df9dc83aa4e4905692ca88beb2f9e91f> fix: support symlinks when commit signing (#3359 <https://redirect.github.com/peter-evans/create-pull-request/issues/3359>)
- `2f38cd2` <https://github.com/peter-evans/create-pull-request/commit/2f38cd26bfebe301a5ee90bdd6550a69dc3ef23f> fix: support submodules when commit signing (#3354 <https://redirect.github.com/peter-evans/create-pull-request/issues/3354>)
- `7a8aeac` <https://github.com/peter-evans/create-pull-request/commit/7a8aeac749996aed943101d8e7dfb0cecc06197e> build(deps-dev): bump eslint from 8.57.0 to 8.57.1 (#3344 <https://redirect.github.com/peter-evans/create-pull-request/issues/3344>)
- `d39d596` <https://github.com/peter-evans/create-pull-request/commit/d39d596a7720fc2c61c9aa5503097fb553431b5e> build(deps-dev): bump `@​types/jest` from 29.5.12 to 29.5.13 (#3343 <https://redirect.github.com/peter-evans/create-pull-request/issues/3343>)
- `f6f978f` <https://github.com/peter-evans/create-pull-request/commit/f6f978fd3dc86c443f758f603d22dc554762c832> docs: correct suggestion for bot setup (#3342 <https://redirect.github.com/peter-evans/create-pull-request/issues/3342>)
- See full diff in compare view <https://github.com/peter-evans/create-pull-request/compare/6cd32fd93684475c31847837f87bb135d40a2b79...5e914681df9dc83aa4e4905692ca88beb2f9e91f>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=peter-evans/create-pull-request&package-manager=github_actions&previous-version=7.0.3&new-version=7.0.5)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/343943
base-commit: 6ed345de43ae0e5d6b5adea86cde97fb1b3abd54
