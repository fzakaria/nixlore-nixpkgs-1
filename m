From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/checkout from 4.1.5 to 4.1.6
Date: Mon, 20 May 2024 12:01:32 +0000
Message-ID: <313108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313108
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/checkout](https://github.com/actions/checkout) from 4.1.5 to 4.1.6.

Release notes
*Sourced from actions/checkout's releases <https://github.com/actions/checkout/releases>.*
<blockquote>
<h2>v4.1.6</h2>
<h2>What's Changed</h2>

- Check platform to set archive extension appropriately by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1732 <https://redirect.github.com/actions/checkout/pull/1732>
- Update for 4.1.6 release by `@​cory-miller` <https://github.com/cory-miller> in actions/checkout#1733 <https://redirect.github.com/actions/checkout/pull/1733>

**Full Changelog**: https://github.com/actions/checkout/compare/v4.1.5...v4.1.6 <https://github.com/actions/checkout/compare/v4.1.5...v4.1.6>
</blockquote>

Changelog
*Sourced from actions/checkout's changelog <https://github.com/actions/checkout/blob/main/CHANGELOG.md>.*
<blockquote>
<h1>Changelog</h1>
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

<h2>v4.0.0</h2>

- Support fetching without the --progress option <https://redirect.github.com/actions/checkout/pull/1067>
- Update to node20 <https://redirect.github.com/actions/checkout/pull/1436>

<h2>v3.6.0</h2>

- Fix: Mark test scripts with Bash'isms to be run via Bash <https://redirect.github.com/actions/checkout/pull/1377>
- Add option to fetch tags even if fetch-depth &gt; 0 <https://redirect.github.com/actions/checkout/pull/579>

<h2>v3.5.3</h2>

- Fix: Checkout fail in self-hosted runners when faulty submodule are checked-in <https://redirect.github.com/actions/checkout/pull/1196>
- Fix typos found by codespell <https://redirect.github.com/actions/checkout/pull/1287>
- Add support for sparse checkouts <https://redirect.github.com/actions/checkout/pull/1369>

<h2>v3.5.2</h2>

- Fix api endpoint for GHES <https://redirect.github.com/actions/checkout/pull/1289>

<h2>v3.5.1</h2>

</blockquote>
... (truncated)

Commits

- `a5ac7e5` <https://github.com/actions/checkout/commit/a5ac7e51b41094c92402da3b24376905380afc29> Update for 4.1.6 release (#1733 <https://redirect.github.com/actions/checkout/issues/1733>)
- `24ed1a3` <https://github.com/actions/checkout/commit/24ed1a352802348c9e4e8d13de9177fb95b537ba> Check platform for extension (#1732 <https://redirect.github.com/actions/checkout/issues/1732>)
- See full diff in compare view <https://github.com/actions/checkout/compare/44c2b7a8a4ea60a981eaca3cf939b5f4305c123b...a5ac7e51b41094c92402da3b24376905380afc29>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/checkout&package-manager=github_actions&previous-version=4.1.5&new-version=4.1.6)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/313108
base-commit: 0c4706a1f0120aebe17521fdf9796f7a74cd4d78
