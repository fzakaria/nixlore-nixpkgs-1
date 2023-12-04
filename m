From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump cachix/install-nix-action from 23 to 24
Date: Mon, 04 Dec 2023 11:07:00 +0000
Message-ID: <272011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272011
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 23 to 24.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
<h2>install-nix-action-v24</h2>

- Nix 2.19.1
- enables KVM on linux
- set `TMPDIR` to avoid potential disk space issues
- don't use the default GitHub token for Enterprise

</blockquote>

Commits

- `7ac1ec2` <https://github.com/cachix/install-nix-action/commit/7ac1ec25491415c381d9b62f0657c7a028df52a7> Nix 2.19.1
- `dc33a21` <https://github.com/cachix/install-nix-action/commit/dc33a216cbd044f83110bee873ffbcfaa075a6e6> Merge pull request #200 <https://redirect.github.com/cachix/install-nix-action/issues/200> from cachix/fix/196
- `2b90cd3` <https://github.com/cachix/install-nix-action/commit/2b90cd313075d73080ff29dcb061b44f1cefe928> Merge pull request #202 <https://redirect.github.com/cachix/install-nix-action/issues/202> from cachix/feature/kvm
- `fe19c91` <https://github.com/cachix/install-nix-action/commit/fe19c91c6b0293441aca084e88a60ee59640922c> feat: enable KVM on Linux if available
- `a56e3a8` <https://github.com/cachix/install-nix-action/commit/a56e3a80896f10bfe28feea2c49695c0225b2485> Merge pull request #199 <https://redirect.github.com/cachix/install-nix-action/issues/199> from jalaziz/tempdir
- `81eb746` <https://github.com/cachix/install-nix-action/commit/81eb746179c512cd2af2b52874a906e8bff47eb0> Update install-nix.sh
- `97a1be3` <https://github.com/cachix/install-nix-action/commit/97a1be3c09645647090b7f312d24568f1b5ef1ef> fix: don't use the default GitHub token for Enterprise
- `2cce1fd` <https://github.com/cachix/install-nix-action/commit/2cce1fd76b6d5513f60cb776b3ea7d9874d849ba> fix: Set TMPDIR to avoid disk space issues
- `300721f` <https://github.com/cachix/install-nix-action/commit/300721fe01bc8c4cf4677859b80e55154023c7d3> Merge pull request #193 <https://redirect.github.com/cachix/install-nix-action/issues/193> from cachix/dependabot/github_actions/actions/checkout-4
- `fe6788c` <https://github.com/cachix/install-nix-action/commit/fe6788c5dea49aece3f6356cb7609a0500cc4bec> chore(deps): bump actions/checkout from 3 to 4
- See full diff in compare view <https://github.com/cachix/install-nix-action/compare/6a9a9e84a173d90b3ffb42c5ddaf9ea033fad011...7ac1ec25491415c381d9b62f0657c7a028df52a7>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/install-nix-action&package-manager=github_actions&previous-version=23&new-version=24)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/272011
base-commit: 869a1157c20b5695f927ddfe44283a3369de4132
