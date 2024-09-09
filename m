From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump peter-evans/create-pull-request from 6.1.0 to 7.0.1
Date: Mon, 09 Sep 2024 11:37:52 +0000
Message-ID: <340750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340750
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [peter-evans/create-pull-request](https://github.com/peter-evans/create-pull-request) from 6.1.0 to 7.0.1.

Release notes
*Sourced from peter-evans/create-pull-request's releases <https://github.com/peter-evans/create-pull-request/releases>.*
<blockquote>
<h2>Create Pull Request v7.0.1</h2>
⚙️ Fixes an issue <https://redirect.github.com/peter-evans/create-pull-request/issues/3311> affecting one particular use case where the action fails on `diff --stat` with `fatal: ambiguous argument`.
<h2>What's Changed</h2>

- build(deps): bump peter-evans/create-pull-request from 6 to 7 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3283 <https://redirect.github.com/peter-evans/create-pull-request/pull/3283>
- build(deps-dev): bump `@​types/node` from 18.19.46 to 18.19.48 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3288 <https://redirect.github.com/peter-evans/create-pull-request/pull/3288>
- build(deps-dev): bump `@​typescript-eslint/parser` from 7.17.0 to 7.18.0 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3289 <https://redirect.github.com/peter-evans/create-pull-request/pull/3289>
- build(deps-dev): bump eslint-plugin-import from 2.29.1 to 2.30.0 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3290 <https://redirect.github.com/peter-evans/create-pull-request/pull/3290>
- build(deps-dev): bump `@​typescript-eslint/eslint-plugin` from 7.17.0 to 7.18.0 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3291 <https://redirect.github.com/peter-evans/create-pull-request/pull/3291>
- fix: handle ambiguous argument failure on diff stat by `@​peter-evans` <https://github.com/peter-evans> in peter-evans/create-pull-request#3312 <https://redirect.github.com/peter-evans/create-pull-request/pull/3312>

**Full Changelog**: https://github.com/peter-evans/create-pull-request/compare/v7.0.0...v7.0.1 <https://github.com/peter-evans/create-pull-request/compare/v7.0.0...v7.0.1>
<h2>Create Pull Request v7.0.0</h2>
:sparkles: Now supports commit signing with bot-generated tokens! See &quot;What's new&quot; below. :writing_hand::robot:
<h3>Behaviour changes</h3>

- Action input `git-token` has been renamed `branch-token`, to be more clear about its purpose. The `branch-token` is the token that the action will use to create and update the branch.
- The action now handles requests that have been rate-limited by GitHub. Requests hitting a primary rate limit will retry twice, for a total of three attempts. Requests hitting a secondary rate limit will not be retried.
- The `pull-request-operation` output now returns `none` when no operation was executed.
- Removed deprecated output environment variable `PULL_REQUEST_NUMBER`. Please use the `pull-request-number` action output instead.

<h3>What's new</h3>

- The action can now sign commits as `github-actions[bot]` when using `GITHUB_TOKEN`, or your own bot when using GitHub App tokens <https://github.com/peter-evans/create-pull-request/blob/HEAD/docs/concepts-guidelines.md#authenticating-with-github-app-generated-tokens>. See commit signing <https://github.com/peter-evans/create-pull-request/blob/HEAD/docs/concepts-guidelines.md#commit-signature-verification-for-bots> for details.
- Action input `draft` now accepts a new value `always-true`. This will set the pull request to draft status when the pull request is updated, as well as on creation.
- A new action input `maintainer-can-modify` indicates whether maintainers can modify <https://docs.github.com/en/pull-requests/collaborating-with-pull-requests/working-with-forks/allowing-changes-to-a-pull-request-branch-created-from-a-fork> the pull request. The default is `true`, which retains the existing behaviour of the action.
- A new output `pull-request-commits-verified` returns `true` or `false`, indicating whether GitHub considers the signature of the branch's commits to be verified.

<h2>What's Changed</h2>

- build(deps-dev): bump `@​types/node` from 18.19.36 to 18.19.39 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3000 <https://redirect.github.com/peter-evans/create-pull-request/pull/3000>
- build(deps-dev): bump ts-jest from 29.1.5 to 29.2.0 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3008 <https://redirect.github.com/peter-evans/create-pull-request/pull/3008>
- build(deps-dev): bump prettier from 3.3.2 to 3.3.3 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3018 <https://redirect.github.com/peter-evans/create-pull-request/pull/3018>
- build(deps-dev): bump ts-jest from 29.2.0 to 29.2.2 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3019 <https://redirect.github.com/peter-evans/create-pull-request/pull/3019>
- build(deps-dev): bump eslint-plugin-prettier from 5.1.3 to 5.2.1 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3035 <https://redirect.github.com/peter-evans/create-pull-request/pull/3035>
- build(deps-dev): bump `@​types/node` from 18.19.39 to 18.19.41 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3037 <https://redirect.github.com/peter-evans/create-pull-request/pull/3037>
- build(deps): bump undici from 6.19.2 to 6.19.4 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3036 <https://redirect.github.com/peter-evans/create-pull-request/pull/3036>
- build(deps-dev): bump ts-jest from 29.2.2 to 29.2.3 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3038 <https://redirect.github.com/peter-evans/create-pull-request/pull/3038>
- build(deps-dev): bump `@​types/node` from 18.19.41 to 18.19.42 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3070 <https://redirect.github.com/peter-evans/create-pull-request/pull/3070>
- build(deps): bump undici from 6.19.4 to 6.19.5 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3086 <https://redirect.github.com/peter-evans/create-pull-request/pull/3086>
- build(deps-dev): bump `@​types/node` from 18.19.42 to 18.19.43 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3087 <https://redirect.github.com/peter-evans/create-pull-request/pull/3087>
- build(deps-dev): bump ts-jest from 29.2.3 to 29.2.4 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3088 <https://redirect.github.com/peter-evans/create-pull-request/pull/3088>
- build(deps): bump undici from 6.19.5 to 6.19.7 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3145 <https://redirect.github.com/peter-evans/create-pull-request/pull/3145>
- build(deps-dev): bump `@​types/node` from 18.19.43 to 18.19.44 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3144 <https://redirect.github.com/peter-evans/create-pull-request/pull/3144>
- Update distribution by `@​actions-bot` <https://github.com/actions-bot> in peter-evans/create-pull-request#3154 <https://redirect.github.com/peter-evans/create-pull-request/pull/3154>
- build(deps): bump undici from 6.19.7 to 6.19.8 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3213 <https://redirect.github.com/peter-evans/create-pull-request/pull/3213>
- build(deps-dev): bump `@​types/node` from 18.19.44 to 18.19.45 by `@​dependabot` <https://github.com/dependabot> in peter-evans/create-pull-request#3214 <https://redirect.github.com/peter-evans/create-pull-request/pull/3214>
- Update distribution by `@​actions-bot` <https://github.com/actions-bot> in peter-evans/create-pull-request#3221 <https://redirect.github.com/peter-evans/create-pull-request/pull/3221>

</blockquote>
... (truncated)

Commits

- `8867c4a` <https://github.com/peter-evans/create-pull-request/commit/8867c4aba1b742c39f8d0ba35429c2dfa4b6cb20> fix: handle ambiguous argument failure on diff stat (#3312 <https://redirect.github.com/peter-evans/create-pull-request/issues/3312>)
- `6073f54` <https://github.com/peter-evans/create-pull-request/commit/6073f5434ba635ff2f4390cddac0059ab04d9409> build(deps-dev): bump `@​typescript-eslint/eslint-plugin` (#3291 <https://redirect.github.com/peter-evans/create-pull-request/issues/3291>)
- `6d01b56` <https://github.com/peter-evans/create-pull-request/commit/6d01b5601c7aca7ad0eb2f8532106269ac38b584> build(deps-dev): bump eslint-plugin-import from 2.29.1 to 2.30.0 (#3290 <https://redirect.github.com/peter-evans/create-pull-request/issues/3290>)
- `25cf845` <https://github.com/peter-evans/create-pull-request/commit/25cf8451c34bbbcbb3ef973b252eb91ec1ad8be9> build(deps-dev): bump `@​typescript-eslint/parser` from 7.17.0 to 7.18.0 (#3289 <https://redirect.github.com/peter-evans/create-pull-request/issues/3289>)
- `d87b980` <https://github.com/peter-evans/create-pull-request/commit/d87b980a0ebf44e8ed8ef733b28171c81ca501af> build(deps-dev): bump `@​types/node` from 18.19.46 to 18.19.48 (#3288 <https://redirect.github.com/peter-evans/create-pull-request/issues/3288>)
- `119d131` <https://github.com/peter-evans/create-pull-request/commit/119d131ea9fd0db1802246d0098211de13a26406> build(deps): bump peter-evans/create-pull-request from 6 to 7 (#3283 <https://redirect.github.com/peter-evans/create-pull-request/issues/3283>)
- `73e6230` <https://github.com/peter-evans/create-pull-request/commit/73e6230af4af8faaeddac4d3f16e25f8a2bd8e4b> docs: update readme
- `c0348e8` <https://github.com/peter-evans/create-pull-request/commit/c0348e860fc89e6cc1f5b623f7b1140d6ee9a2d5> ci: add v7 to workflow
- `4320041` <https://github.com/peter-evans/create-pull-request/commit/4320041ed380b20e97d388d56a7fb4f9b8c20e79> feat: signed commits (v7) (#3057 <https://redirect.github.com/peter-evans/create-pull-request/issues/3057>)
- `0c2a66f` <https://github.com/peter-evans/create-pull-request/commit/0c2a66fe4af462aa0761939bd32efbdd46592737> build(deps-dev): bump ts-jest from 29.2.4 to 29.2.5 (#3256 <https://redirect.github.com/peter-evans/create-pull-request/issues/3256>)
- Additional commits viewable in compare view <https://github.com/peter-evans/create-pull-request/compare/c5a7806660adbe173f04e3e038b0ccdcd758773c...8867c4aba1b742c39f8d0ba35429c2dfa4b6cb20>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=peter-evans/create-pull-request&package-manager=github_actions&previous-version=6.1.0&new-version=7.0.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/340750
base-commit: 6ae34b4c742ce9ab7704a9603bbb59c841b068c4
