From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump cachix/cachix-action from 15 to 16
Date: Mon, 17 Mar 2025 11:37:31 +0000
Message-ID: <390646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390646
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[//]: # (dependabot-start)
⚠️  **Dependabot is rebasing this PR** ⚠️

Rebasing might not happen immediately, so don't worry if this takes some time.

Note: if you make any changes to this PR yourself, they will take precedence over the rebase.

---

[//]: # (dependabot-end)

Bumps [cachix/cachix-action](https://github.com/cachix/cachix-action) from 15 to 16.

Release notes
*Sourced from cachix/cachix-action's releases <https://github.com/cachix/cachix-action/releases>.*
<blockquote>
<h2>v16</h2>
<h2>What's Changed</h2>

- Add a small delay to allow post-build hooks to flush through by `@​sandydoo` <https://github.com/sandydoo> in cachix/cachix-action#196 <https://redirect.github.com/cachix/cachix-action/pull/196>
- Upgraded dependencies

**Full Changelog**: https://github.com/cachix/cachix-action/compare/v15...v16 <https://github.com/cachix/cachix-action/compare/v15...v16>
</blockquote>

Commits

- `0fc0201` <https://github.com/cachix/cachix-action/commit/0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad> Merge pull request #201 <https://redirect.github.com/cachix/cachix-action/issues/201> from cachix/bump-deps
- `9ff160d` <https://github.com/cachix/cachix-action/commit/9ff160dfdf7eb86c1a015019ab61735c71f20c1b> dist: build
- `43208f1` <https://github.com/cachix/cachix-action/commit/43208f11653918d2dbfbae2324fed81dbb142c16> deps: pnpm update
- `177fc8b` <https://github.com/cachix/cachix-action/commit/177fc8ba87629fdd84cdc46eeb62708a02c91669> ci: run private cache tests when secrets are available
- `9bb3a15` <https://github.com/cachix/cachix-action/commit/9bb3a15fdb8235fe9ad2ceb2eabbf9244f8792cf> deps: devenv update
- `be5295a` <https://github.com/cachix/cachix-action/commit/be5295a636153b6ad194d3245f78f8e0b78dc704> Merge pull request #197 <https://redirect.github.com/cachix/cachix-action/issues/197> from cachix/dev-restructure
- `dbbedb8` <https://github.com/cachix/cachix-action/commit/dbbedb8579422142411526a74bec592bd3c595e2> ci: split build and test scripts
- `a3f805d` <https://github.com/cachix/cachix-action/commit/a3f805d98835c8b30abf35a497bf6fe0c37b4777> ci: build once with devenv
- `c48cfdb` <https://github.com/cachix/cachix-action/commit/c48cfdb2ec02154c9068f4de72b5149b1eb3abff> ci: switch out yarn
- `9af8150` <https://github.com/cachix/cachix-action/commit/9af815036c1a51c73e74de739f2a2c7ce39bab3b> dist: rebuild
- Additional commits viewable in compare view <https://github.com/cachix/cachix-action/compare/ad2ddac53f961de1989924296a1f236fcfbaa4fc...0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/cachix-action&package-manager=github_actions&previous-version=15&new-version=16)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/390646
base-commit: 844ac1d72c1e68fdd0e8c99101e64bf67227060e
