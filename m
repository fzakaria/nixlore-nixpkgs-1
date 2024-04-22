From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump peter-evans/create-pull-request from 6.0.2 to 6.0.4
Date: Mon, 22 Apr 2024 11:32:00 +0000
Message-ID: <305980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305980
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [peter-evans/create-pull-request](https://github.com/peter-evans/create-pull-request) from 6.0.2 to 6.0.4.

Release notes
*Sourced from peter-evans/create-pull-request's releases <https://github.com/peter-evans/create-pull-request/releases>.*
<blockquote>
<h2>Create Pull Request v6.0.4</h2>
⚡ Improves performance in some cases for very large git repositories.
<h2>What's Changed</h2>

- perf: limit the fetch depth of pr branch by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#2857 <https://redirect.github.com/peter-evans/create-pull-request/pull/2857>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v6.0.3...v6.0.4 <https://github.com/peter-evans/create-pull-request/compare/v6.0.3...v6.0.4>
<h2>Create Pull Request v6.0.3</h2>
⚡ Improves performance of the `push-to-fork` feature.
<h2>What's Changed</h2>

- build(deps-dev): bump `@​types/node` from 18.19.23 to 18.19.25 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2826 <https://redirect.github.com/peter-evans/create-pull-request/pull/2826>
- build(deps-dev): bump `@​types/node` from 18.19.25 to 18.19.26 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2831 <https://redirect.github.com/peter-evans/create-pull-request/pull/2831>
- build(deps-dev): bump `@​types/node` from 18.19.26 to 18.19.28 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2836 <https://redirect.github.com/peter-evans/create-pull-request/pull/2836>
- build(deps-dev): bump `@​types/node` from 18.19.28 to 18.19.31 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#2842 <https://redirect.github.com/peter-evans/create-pull-request/pull/2842>
- fix: drop unnecessary fetch with unshallow on push-to-fork by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#2849 <https://redirect.github.com/peter-evans/create-pull-request/pull/2849>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v6.0.2...v6.0.3 <https://github.com/peter-evans/create-pull-request/compare/v6.0.2...v6.0.3>
</blockquote>

Commits

- `9153d83` <https://github.com/peter-evans/create-pull-request/commit/9153d834b60caba6d51c9b9510b087acf9f33f83> perf: limit the fetch depth of pr branch (#2857 <https://redirect.github.com/peter-evans/create-pull-request/issues/2857>)
- `c55203c` <https://github.com/peter-evans/create-pull-request/commit/c55203cfde3e5c11a452d352b4393e68b85b4533> fix: drop unnecessary fetch with unshallow on push-to-fork (#2849 <https://redirect.github.com/peter-evans/create-pull-request/issues/2849>)
- `6ce4eca` <https://github.com/peter-evans/create-pull-request/commit/6ce4eca6b6db0ff4f4d1b542dce50e785446dc27> build(deps-dev): bump `@​types/node` from 18.19.28 to 18.19.31 (#2842 <https://redirect.github.com/peter-evans/create-pull-request/issues/2842>)
- `36ef0ed` <https://github.com/peter-evans/create-pull-request/commit/36ef0ed92fad84020ab7eb31a226f860a2b8a886> build(deps-dev): bump `@​types/node` from 18.19.26 to 18.19.28 (#2836 <https://redirect.github.com/peter-evans/create-pull-request/issues/2836>)
- `8500972` <https://github.com/peter-evans/create-pull-request/commit/8500972a1322d52aebd0e3050bc201599f71661f> build(deps-dev): bump `@​types/node` from 18.19.25 to 18.19.26 (#2831 <https://redirect.github.com/peter-evans/create-pull-request/issues/2831>)
- `bda5ade` <https://github.com/peter-evans/create-pull-request/commit/bda5ade93c911e31761cd3de26f6df3d5b00f88f> build(deps-dev): bump `@​types/node` from 18.19.23 to 18.19.25 (#2826 <https://redirect.github.com/peter-evans/create-pull-request/issues/2826>)
- See full diff in compare view <https://github.com/peter-evans/create-pull-request/compare/70a41aba780001da0a30141984ae2a0c95d8704e...9153d834b60caba6d51c9b9510b087acf9f33f83>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=peter-evans/create-pull-request&package-manager=github_actions&previous-version=6.0.2&new-version=6.0.4)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/305980
base-commit: ee1428c6543df8ad9f497af343fad8ac6be1d900
