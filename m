From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/create-github-app-token from 1.11.7 to 2.0.2
Date: Mon, 07 Apr 2025 11:47:13 +0000
Message-ID: <396810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396810
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/create-github-app-token](https://github.com/actions/create-github-app-token) from 1.11.7 to 2.0.2.

Release notes
*Sourced from actions/create-github-app-token's releases <https://github.com/actions/create-github-app-token/releases>.*
<blockquote>
<h2>v2.0.2</h2>
<h2>2.0.2 <https://github.com/actions/create-github-app-token/compare/v2.0.1...v2.0.2> (2025-04-03)</h2>
<h3>Bug Fixes</h3>

- improve log messages for token creation (#226 <https://redirect.github.com/actions/create-github-app-token/issues/226>) (eaef294 <https://github.com/actions/create-github-app-token/commit/eaef29498fbc63724aabd0a6e832efd41baf2cc7>)

<h2>v2.0.1</h2>
<h2>2.0.1 <https://github.com/actions/create-github-app-token/compare/v2.0.0...v2.0.1> (2025-04-03)</h2>
<h3>Bug Fixes</h3>

- **deps:** bump the production-dependencies group across 1 directory with 2 updates (#228 <https://redirect.github.com/actions/create-github-app-token/issues/228>) (2411bfc <https://github.com/actions/create-github-app-token/commit/2411bfc7923448badb7a1faf23017f382e0fb895>)

<h2>v2.0.0</h2>
<h1>2.0.0 <https://github.com/actions/create-github-app-token/compare/v1.12.0...v2.0.0> (2025-04-03)</h1>

- feat!: remove deprecated inputs (#213 <https://redirect.github.com/actions/create-github-app-token/issues/213>) (5cc811b <https://github.com/actions/create-github-app-token/commit/5cc811bc40176329bb642bff9e5d9e356099ad2a>)

<h3>BREAKING CHANGES</h3>

- Removed deprecated inputs (`app_id`, `private_key`, `skip_token_revoke`) and made `app-id` and `private-key` required in the action configuration.

<h2>v1.12.0</h2>
<h1>1.12.0 <https://github.com/actions/create-github-app-token/compare/v1.11.7...v1.12.0> (2025-03-27)</h1>
<h3>Features</h3>

- permissions (#168 <https://redirect.github.com/actions/create-github-app-token/issues/168>) (0e0aa99 <https://github.com/actions/create-github-app-token/commit/0e0aa99a86bd82ec98421533ae985fef61554361>)

</blockquote>

Commits

- `3ff1caa` <https://github.com/actions/create-github-app-token/commit/3ff1caaa28b64c9cc276ce0a02e2ff584f3900c5> build(release): 2.0.2 [skip ci]
- `eaef294` <https://github.com/actions/create-github-app-token/commit/eaef29498fbc63724aabd0a6e832efd41baf2cc7> fix: improve log messages for token creation (#226 <https://redirect.github.com/actions/create-github-app-token/issues/226>)
- `86e2496` <https://github.com/actions/create-github-app-token/commit/86e24964d68ec4c8b52e8e73e2592920edeef469> build(release): 2.0.1 [skip ci]
- `2411bfc` <https://github.com/actions/create-github-app-token/commit/2411bfc7923448badb7a1faf23017f382e0fb895> fix(deps): bump the production-dependencies group across 1 directory with 2 u...
- `f17d09a` <https://github.com/actions/create-github-app-token/commit/f17d09a7b5793a4b0dc1a459bbf5edf546efc2a6> build(deps-dev): bump the development-dependencies group with 3 updates (#225 <https://redirect.github.com/actions/create-github-app-token/issues/225>)
- `e250d17` <https://github.com/actions/create-github-app-token/commit/e250d17c7aa1d7a66d86612292ee003805805f23> ci(update-permission-inputs): add permissions (#230 <https://redirect.github.com/actions/create-github-app-token/issues/230>)
- `ed258b4` <https://github.com/actions/create-github-app-token/commit/ed258b491a44c74d929fca53dd9bdda60715a176> Rename workflow
- `5c652ca` <https://github.com/actions/create-github-app-token/commit/5c652ca715a5ee7310cdd4924fdad2fa34e49f85> Update update-inputs.yml
- `60ee75d` <https://github.com/actions/create-github-app-token/commit/60ee75db786fa4aab3e3f79d4f9a89671e5c05cc> ci(update-inputs): create initial version (#229 <https://redirect.github.com/actions/create-github-app-token/issues/229>)
- `064492a` <https://github.com/actions/create-github-app-token/commit/064492a9a1762067169d50c792a7dc02bc3d1254> build(release): 2.0.0 [skip ci]
- Additional commits viewable in compare view <https://github.com/actions/create-github-app-token/compare/af35edadc00be37caa72ed9f3e6d5f7801bfdf09...3ff1caaa28b64c9cc276ce0a02e2ff584f3900c5>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/create-github-app-token&package-manager=github_actions&previous-version=1.11.7&new-version=2.0.2)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/396810
base-commit: d1a3c6a836e454f814d0c6a9699fe047f6ffcfab
