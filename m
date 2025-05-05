From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump cachix/install-nix-action from 31.2.0 to 31.3.0
Date: Mon, 05 May 2025 11:37:18 +0000
Message-ID: <404347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404347
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 31.2.0 to 31.3.0.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
<h2>v31.3.0</h2>
<h2>What's Changed</h2>

- feat: Pin actions to hashes by `@​l0b0` <https://github.com/l0b0> in cachix/install-nix-action#201 <https://redirect.github.com/cachix/install-nix-action/pull/201>
- chore(deps): bump actions/checkout from 4.1.1 to 4.2.2 by `@​dependabot` <https://github.com/dependabot> in cachix/install-nix-action#234 <https://redirect.github.com/cachix/install-nix-action/pull/234>
- docs: document how to provide AWS credentials to the nix-daemon by `@​sandydoo` <https://github.com/sandydoo> in cachix/install-nix-action#235 <https://redirect.github.com/cachix/install-nix-action/pull/235>
- nix: 2.28.2 -&gt; 2.28.3 by `@​Mic92` <https://github.com/Mic92> in cachix/install-nix-action#236 <https://redirect.github.com/cachix/install-nix-action/pull/236>

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v31.2.0...v31.3.0 <https://github.com/cachix/install-nix-action/compare/v31.2.0...v31.3.0>
</blockquote>

Commits

- `5261181` <https://github.com/cachix/install-nix-action/commit/526118121621777ccd86f79b04685a9319637641> Merge pull request #236 <https://redirect.github.com/cachix/install-nix-action/issues/236> from Mic92/nix-2.28.3
- `b2b89c6` <https://github.com/cachix/install-nix-action/commit/b2b89c6cb12d1cf229b3b605413344a7b701a4b5> nix: 2.28.2 -&gt; 2.28.3
- `0c65bbe` <https://github.com/cachix/install-nix-action/commit/0c65bbe3c162ed9a89926c7e842b24c44237f29f> Merge pull request #235 <https://redirect.github.com/cachix/install-nix-action/issues/235> from cachix/docs-aws-creds
- `4f800b7` <https://github.com/cachix/install-nix-action/commit/4f800b725cedc2e2ce9fe7ab2693296ba2fd559f> docs: document how to provide AWS credentials to the nix-daemon
- `80f8d94` <https://github.com/cachix/install-nix-action/commit/80f8d94dab904685e22213330f7fd9811096f55f> Merge pull request #234 <https://redirect.github.com/cachix/install-nix-action/issues/234> from cachix/dependabot/github_actions/actions/checkou...
- `83772d1` <https://github.com/cachix/install-nix-action/commit/83772d105a0277f40fbedafc4d2a510eb498a42c> chore(deps): bump actions/checkout from 4.1.1 to 4.2.2
- `48cf9b5` <https://github.com/cachix/install-nix-action/commit/48cf9b584964ef5392f873d37873fb6476b7ecdd> Merge pull request #201 <https://redirect.github.com/cachix/install-nix-action/issues/201> from l0b0/feat/pin-actions
- `eafea80` <https://github.com/cachix/install-nix-action/commit/eafea807c1589a882490ac9966da36927d394cb4> remove unused gitignores
- `9b4ef2f` <https://github.com/cachix/install-nix-action/commit/9b4ef2ff2d3ee4f8f56a24c61504009201dadd94> docs: add release notes
- `f3ff3f9` <https://github.com/cachix/install-nix-action/commit/f3ff3f99d80ed5a150e133764915d1b0a94da318> feat: Pin actions to hashes
- See full diff in compare view <https://github.com/cachix/install-nix-action/compare/754537aaedb35f72ab11a60cc162c49ef3016495...526118121621777ccd86f79b04685a9319637641>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/install-nix-action&package-manager=github_actions&previous-version=31.2.0&new-version=31.3.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/404347
base-commit: 75a9d87dd496b6f937c71b52131520091353bb75
