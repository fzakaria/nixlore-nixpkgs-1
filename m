From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/checkout from 4.2.1 to 4.2.2
Date: Mon, 28 Oct 2024 11:50:57 +0000
Message-ID: <351869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351869
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/checkout](https://github.com/actions/checkout) from 4.2.1 to 4.2.2.

Release notes
*Sourced from actions/checkout's releases <https://github.com/actions/checkout/releases>.*
<blockquote>
<h2>v4.2.2</h2>
<h2>What's Changed</h2>

- `url-helper.ts` now leverages well-known environment variables by `@​jww3` <https://github.com/jww3> in actions/checkout#1941 <https://redirect.github.com/actions/checkout/pull/1941>
- Expand unit test coverage for `isGhes` by `@​jww3` <https://github.com/jww3> in actions/checkout#1946 <https://redirect.github.com/actions/checkout/pull/1946>

**Full Changelog**: https://github.com/actions/checkout/compare/v4.2.1...v4.2.2 <https://github.com/actions/checkout/compare/v4.2.1...v4.2.2>
</blockquote>

Changelog
*Sourced from actions/checkout's changelog <https://github.com/actions/checkout/blob/main/CHANGELOG.md>.*
<blockquote>
<h1>Changelog</h1>
<h2>v4.2.2</h2>

- `url-helper.ts` now leverages well-known environment variables by `@​jww3` <https://github.com/jww3> in actions/checkout#1941 <https://redirect.github.com/actions/checkout/pull/1941>
- Expand unit test coverage for `isGhes` by `@​jww3` <https://github.com/jww3> in actions/checkout#1946 <https://redirect.github.com/actions/checkout/pull/1946>

<h2>v4.2.1</h2>

- Check out other refs/* by commit if provided, fall back to ref by `@​orhantoy` <https://github.com/orhantoy> in actions/checkout#1924 <https://redirect.github.com/actions/checkout/pull/1924>

<h2>v4.2.0</h2>

- Add Ref and Commit outputs by `@​lucacome` <https://github.com/lucacome> in actions/checkout#1180 <https://redirect.github.com/actions/checkout/pull/1180>
- Dependency updates by `@​dependabot` <https://github.com/dependabot>- actions/checkout#1777 <https://redirect.github.com/actions/checkout/pull/1777>, actions/checkout#1872 <https://redirect.github.com/actions/checkout/pull/1872>

<h2>v4.1.7</h2>

- Bump the minor-npm-dependencies group across 1 directory with 4 updates by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1739 <https://redirect.github.com/actions/checkout/pull/1739>
- Bump actions/checkout from 3 to 4 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1697 <https://redirect.github.com/actions/checkout/pull/1697>
- Check out other refs/* by commit by `@​orhantoy` <https://github.com/orhantoy> in actions/checkout#1774 <https://redirect.github.com/actions/checkout/pull/1774>
- Pin actions/checkout's own workflows to a known, good, stable version. by `@​jww3` <https://github.com/jww3> in actions/checkout#1776 <https://redirect.github.com/actions/checkout/pull/1776>

<h2>v4.1.6</h2>

- Check platform to set archive extension appropriately by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1732 <https://redirect.github.com/actions/checkout/pull/1732>

<h2>v4.1.5</h2>

- Update NPM dependencies by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1703 <https://redirect.github.com/actions/checkout/pull/1703>
- Bump github/codeql-action from 2 to 3 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1694 <https://redirect.github.com/actions/checkout/pull/1694>
- Bump actions/setup-node from 1 to 4 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1696 <https://redirect.github.com/actions/checkout/pull/1696>
- Bump actions/upload-artifact from 2 to 4 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1695 <https://redirect.github.com/actions/checkout/pull/1695>
- README: Suggest `user.email` to be `41898282+github-actions[bot]@users.noreply.github.com` by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1707 <https://redirect.github.com/actions/checkout/pull/1707>

<h2>v4.1.4</h2>

- Disable `extensions.worktreeConfig` when disabling `sparse-checkout` by `@​jww3` <https://github.com/jww3> in actions/checkout#1692 <https://redirect.github.com/actions/checkout/pull/1692>
- Add dependabot config by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1688 <https://redirect.github.com/actions/checkout/pull/1688>
- Bump the minor-actions-dependencies group with 2 updates by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1693 <https://redirect.github.com/actions/checkout/pull/1693>
- Bump word-wrap from 1.2.3 to 1.2.5 by `@​dependabot` <https://github.com/dependabot> in actions/checkout#1643 <https://redirect.github.com/actions/checkout/pull/1643>

<h2>v4.1.3</h2>

- Check git version before attempting to disable `sparse-checkout` by `@​jww3` <https://github.com/jww3> in actions/checkout#1656 <https://redirect.github.com/actions/checkout/pull/1656>
- Add SSH user parameter by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1685 <https://redirect.github.com/actions/checkout/pull/1685>
- Update `actions/checkout` version in `update-main-version.yml` by `@​jww3` <https://github.com/jww3> in actions/checkout#1650 <https://redirect.github.com/actions/checkout/pull/1650>

<h2>v4.1.2</h2>

- Fix: Disable sparse checkout whenever `sparse-checkout` option is not present `@​dscho` <https://github.com/dscho> in actions/checkout#1598 <https://redirect.github.com/actions/checkout/pull/1598>

<h2>v4.1.1</h2>

- Correct link to GitHub Docs by `@​peterbe` <https://github.com/peterbe> in actions/checkout#1511 <https://redirect.github.com/actions/checkout/pull/1511>
- Link to release page from what's new section by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1514 <https://redirect.github.com/actions/checkout/pull/1514>

<h2>v4.1.0</h2>

- Add support for partial checkout filters <https://redirect.github.com/actions/checkout/pull/1396>

</blockquote>
... (truncated)

Commits

- `11bd719` <https://github.com/actions/checkout/commit/11bd71901bbe5b1630ceea73d27597364c9af683> Prepare 4.2.2 Release (#1953 <https://redirect.github.com/actions/checkout/issues/1953>)
- `e3d2460` <https://github.com/actions/checkout/commit/e3d2460bbb42d7710191569f88069044cfb9d8cf> Expand unit test coverage (#1946 <https://redirect.github.com/actions/checkout/issues/1946>)
- `163217d` <https://github.com/actions/checkout/commit/163217dfcd28294438ea1c1c149cfaf66eec283e> `url-helper.ts` now leverages well-known environment variables. (#1941 <https://redirect.github.com/actions/checkout/issues/1941>)
- See full diff in compare view <https://github.com/actions/checkout/compare/eef61447b9ff4aafe5dcd4e0bbf5d482be7e7871...11bd71901bbe5b1630ceea73d27597364c9af683>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/checkout&package-manager=github_actions&previous-version=4.2.1&new-version=4.2.2)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/351869
base-commit: 79e953a9d8cc26c71e1f60621f2b772ab544ae8c
