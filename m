From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump peter-evans/create-pull-request from 5.0.2 to 6.0.0
Date: Mon, 05 Feb 2024 11:04:55 +0000
Message-ID: <286475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286475
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [peter-evans/create-pull-request](https://github.com/peter-evans/create-pull-request) from 5.0.2 to 6.0.0.

Release notes
*Sourced from peter-evans/create-pull-request's releases <https://github.com/peter-evans/create-pull-request/releases>.*
<blockquote>
<h2>Create Pull Request v6.0.0</h2>
<h2>Behaviour changes</h2>

- The default values for `author` and `committer` have changed. See &quot;What's new&quot; below for details. If you are overriding the default values you will not be affected by this change.
- On completion, the action now removes the temporary git remote configuration it adds when using `push-to-fork`. This should not affect you unless you were using the temporary configuration for some other purpose after the action completes.

<h2>What's new</h2>

- Updated runtime to Node.js 20

- The action now requires a minimum version of v2.308.0 <https://github.com/actions/runner/releases/tag/v2.308.0> for the Actions runner. Update self-hosted runners to v2.308.0 or later to ensure compatibility.

- The default value for `author` has been changed to `${{ github.actor }} &lt;${{ github.actor_id }}+${{ github.actor }}@users.noreply.github.com&gt;`. The change adds the `${{ github.actor_id }}+` prefix to the email address to align with GitHub's standard format for the author email address.
- The default value for `committer` has been changed to `github-actions[bot] &lt;41898282+github-actions[bot]@users.noreply.github.com&gt;`. This is to align with the default GitHub Actions bot user account.
- Adds input `git-token`, the Personal Access Token (PAT) <https://docs.github.com/en/github/authenticating-to-github/creating-a-personal-access-token> that the action will use for git operations. This input defaults to the value of `token`. Use this input if you would like the action to use a different token for git operations than the one used for the GitHub API.
- `push-to-fork` now supports pushing to sibling repositories in the same network.
- Previously, when using `push-to-fork`, the action did not remove temporary git remote configuration it adds during execution. This has been fixed and the configuration is now removed when the action completes.
- If the pull request body is truncated due to exceeding the maximum length, the action will now suffix the body with the message &quot;...*[Pull request body truncated]*&quot; to indicate that the body has been truncated.
- The action now uses `--unshallow` only when necessary, rather than as a default argument of `git fetch`. This should improve performance, particularly for large git repositories with extensive commit history.
- The action can now be executed on one GitHub server and create pull requests on a *different* GitHub server. Server products include GitHub hosted (github.com), GitHub Enterprise Server (GHES), and GitHub Enterprise Cloud (GHEC). For example, the action can be executed on GitHub hosted and create pull requests on a GHES or GHEC instance.

<h2>What's Changed</h2>

- Update distribution by `@​actions-bot` <https://github.com/actions-bot> in peter-evans/create-pull-request#2086 <https://redirect.github.com/peter-evans/create-pull-request/pull/2086>
- fix crazy-max/ghaction-import-gp parameters by `@​fharper` <https://github.com/fharper> in peter-evans/create-pull-request#2177 <https://redirect.github.com/peter-evans/create-pull-request/pull/2177>
- Update distribution by `@​actions-bot` <https://github.com/actions-bot> in peter-evans/create-pull-request#2364 <https://redirect.github.com/peter-evans/create-pull-request/pull/2364>
- Use checkout v4 by `@​okuramasafumi` <https://github.com/okuramasafumi> in peter-evans/create-pull-request#2521 <https://redirect.github.com/peter-evans/create-pull-request/pull/2521>
- Note about `delete-branch` by `@​dezren39` <https://github.com/dezren39> in peter-evans/create-pull-request#2631 <https://redirect.github.com/peter-evans/create-pull-request/pull/2631>
- 98 dependency updates by `@​dependabot` <https://github.com/dependabot>

<h2>New Contributors</h2>

- `@​fharper` <https://github.com/fharper> made their first contribution in peter-evans/create-pull-request#2177 <https://redirect.github.com/peter-evans/create-pull-request/pull/2177>
- `@​okuramasafumi` <https://github.com/okuramasafumi> made their first contribution in peter-evans/create-pull-request#2521 <https://redirect.github.com/peter-evans/create-pull-request/pull/2521>
- `@​dezren39` <https://github.com/dezren39> made their first contribution in peter-evans/create-pull-request#2631 <https://redirect.github.com/peter-evans/create-pull-request/pull/2631>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v5.0.2...v6.0.0 <https://github.com/peter-evans/create-pull-request/compare/v5.0.2...v6.0.0>
</blockquote>

Commits

- `b1ddad2` <https://github.com/peter-evans/create-pull-request/commit/b1ddad2c994a25fbc81a28b3ec0e368bb2021c50> feat: v6 (#2717 <https://redirect.github.com/peter-evans/create-pull-request/issues/2717>)
- `bb80902` <https://github.com/peter-evans/create-pull-request/commit/bb809027fda03cc267431a7d36a88148eb9f3846> build(deps-dev): bump `@​types/node` from 18.19.8 to 18.19.10 (#2712 <https://redirect.github.com/peter-evans/create-pull-request/issues/2712>)
- `e0037d4` <https://github.com/peter-evans/create-pull-request/commit/e0037d470cdeb1c8133acfba89af08639bb69eb3> build(deps): bump peter-evans/create-or-update-comment from 3 to 4 (#2702 <https://redirect.github.com/peter-evans/create-pull-request/issues/2702>)
- `94b1f99` <https://github.com/peter-evans/create-pull-request/commit/94b1f99e3a73880074d0e669c3b69d376cc8ceae> build(deps): bump peter-evans/find-comment from 2 to 3 (#2703 <https://redirect.github.com/peter-evans/create-pull-request/issues/2703>)
- `69c27ea` <https://github.com/peter-evans/create-pull-request/commit/69c27eaf4a14a67b5362a51e681f83d3d5e0f96b> build(deps-dev): bump ts-jest from 29.1.1 to 29.1.2 (#2685 <https://redirect.github.com/peter-evans/create-pull-request/issues/2685>)
- `7ea722a` <https://github.com/peter-evans/create-pull-request/commit/7ea722a0f6286a45eb3005280d83575a74bc8fef> build(deps-dev): bump prettier from 3.2.2 to 3.2.4 (#2684 <https://redirect.github.com/peter-evans/create-pull-request/issues/2684>)
- `5ee839a` <https://github.com/peter-evans/create-pull-request/commit/5ee839affd4c87811108724370a2819a40e2e5d3> build(deps-dev): bump `@​types/node` from 18.19.7 to 18.19.8 (#2683 <https://redirect.github.com/peter-evans/create-pull-request/issues/2683>)
- `60fc256` <https://github.com/peter-evans/create-pull-request/commit/60fc256c678e6ed78d0d42e09675c9beba09cb94> build(deps-dev): bump eslint-plugin-prettier from 5.1.2 to 5.1.3 (#2660 <https://redirect.github.com/peter-evans/create-pull-request/issues/2660>)
- `0c67723` <https://github.com/peter-evans/create-pull-request/commit/0c677233614c017442253060c74fd2cb7ff349fc> build(deps-dev): bump `@​types/node` from 18.19.5 to 18.19.7 (#2661 <https://redirect.github.com/peter-evans/create-pull-request/issues/2661>)
- `4e288e8` <https://github.com/peter-evans/create-pull-request/commit/4e288e851b95bd1362e281a255094fcc47ada675> build(deps-dev): bump prettier from 3.1.1 to 3.2.2 (#2659 <https://redirect.github.com/peter-evans/create-pull-request/issues/2659>)
- Additional commits viewable in compare view <https://github.com/peter-evans/create-pull-request/compare/153407881ec5c347639a548ade7d8ad1d6740e38...b1ddad2c994a25fbc81a28b3ec0e368bb2021c50>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=peter-evans/create-pull-request&package-manager=github_actions&previous-version=5.0.2&new-version=6.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/286475
base-commit: b42f7df89d8d0daa47f79a14a2791b7a1fee7c12
