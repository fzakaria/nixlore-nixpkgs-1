From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump cachix/cachix-action from 14 to 15
Date: Mon, 27 May 2024 11:42:51 +0000
Message-ID: <315065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315065
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/cachix-action](https://github.com/cachix/cachix-action) from 14 to 15.

Release notes
*Sourced from cachix/cachix-action's releases <https://github.com/cachix/cachix-action/releases>.*
<blockquote>
<h2>cachix-action-v15</h2>
<h2>What's Changed</h2>

- Pass `cachixArgs` to the daemon by `@​sandydoo` <https://github.com/sandydoo> in cachix/cachix-action#177 <https://redirect.github.com/cachix/cachix-action/pull/177>
- Support path filtering when using the daemon by `@​sandydoo` <https://github.com/sandydoo> in cachix/cachix-action#182 <https://redirect.github.com/cachix/cachix-action/pull/182>
- Skip prep steps if using `pathsToPush` by `@​sandydoo` <https://github.com/sandydoo> in cachix/cachix-action#180 <https://redirect.github.com/cachix/cachix-action/pull/180>
- store-scan: improve error handling when listing the store fails by `@​sandydoo` <https://github.com/sandydoo> in cachix/cachix-action#183 <https://redirect.github.com/cachix/cachix-action/pull/183>

**Full Changelog**: https://github.com/cachix/cachix-action/compare/v14...v15 <https://github.com/cachix/cachix-action/compare/v14...v15>
</blockquote>

Commits

- `ad2ddac` <https://github.com/cachix/cachix-action/commit/ad2ddac53f961de1989924296a1f236fcfbaa4fc> Merge pull request #184 <https://redirect.github.com/cachix/cachix-action/issues/184> from cachix/dependabot/github_actions/cachix/install-...
- `403a1b5` <https://github.com/cachix/cachix-action/commit/403a1b5dadbdd11bf4858c4815d44727e02634f2> chore(deps): bump cachix/install-nix-action from 26 to 27
- `132bc97` <https://github.com/cachix/cachix-action/commit/132bc971f5f5691aadd0d1de82b438c366178557> Merge pull request #183 <https://redirect.github.com/cachix/cachix-action/issues/183> from cachix/fix-179
- `662a883` <https://github.com/cachix/cachix-action/commit/662a8831beb5acada52cd71dc06ef391c85066e6> store-scan: use runner or os temp dirs
- `08dcf70` <https://github.com/cachix/cachix-action/commit/08dcf70a394cd1cef74b9d2ddc5ba3179b2ff586> store-scan: improve error handling when store listing fails
- `991af99` <https://github.com/cachix/cachix-action/commit/991af99d4b9844e58d4aab92f0c7d8ecf9acbe72> Skip prep steps if using `pathsToPush` (#180 <https://redirect.github.com/cachix/cachix-action/issues/180>)
- `74587ee` <https://github.com/cachix/cachix-action/commit/74587ee9209c44c9cc2da93ee9f97487711bf260> Merge pull request #182 <https://redirect.github.com/cachix/cachix-action/issues/182> from cachix/support-daemon-push-filter
- `5ee8857` <https://github.com/cachix/cachix-action/commit/5ee8857e76faa3dbcbee50e47801c572b7524636> Fix syntax
- `7431d10` <https://github.com/cachix/cachix-action/commit/7431d10acad17978eb5775c6ded207c34714bda0> Use bash in post-build hook
- `ad440c0` <https://github.com/cachix/cachix-action/commit/ad440c0fec35d27eaeca5a4b88ebfdbbcc706ecf> Make `pushFilter` filter out just the positive matches
- Additional commits viewable in compare view <https://github.com/cachix/cachix-action/compare/18cf96c7c98e048e10a83abd92116114cd8504be...ad2ddac53f961de1989924296a1f236fcfbaa4fc>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/cachix-action&package-manager=github_actions&previous-version=14&new-version=15)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/315065
base-commit: baf1c6e1a4aac1619a77336a3af65552fee3b01f
