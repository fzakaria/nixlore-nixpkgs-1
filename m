From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump cachix/install-nix-action from 30 to 31
Date: Mon, 17 Mar 2025 11:39:47 +0000
Message-ID: <390647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390647
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 30 to 31.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
<h2>v31</h2>
<h2>What's Changed</h2>

- nix: 2.24.9 -&gt; 2.25.2 by `@​Mic92` <https://github.com/Mic92> in cachix/install-nix-action#218 <https://redirect.github.com/cachix/install-nix-action/pull/218>
- ci: fix latest installer tests by `@​sandydoo` <https://github.com/sandydoo> in cachix/install-nix-action#220 <https://redirect.github.com/cachix/install-nix-action/pull/220>
- ci: add ubuntu-24.04-arm to matrix by `@​msgilligan` <https://github.com/msgilligan> in cachix/install-nix-action#221 <https://redirect.github.com/cachix/install-nix-action/pull/221>
- nix: 2.25.2 -&gt; 2.26.2 by `@​Mic92` <https://github.com/Mic92> in cachix/install-nix-action#226 <https://redirect.github.com/cachix/install-nix-action/pull/226>
- nix: 2.26.2 -&gt; 2.26.3 by `@​sandydoo` <https://github.com/sandydoo> in cachix/install-nix-action#228 <https://redirect.github.com/cachix/install-nix-action/pull/228>

<h2>New Contributors</h2>

- `@​msgilligan` <https://github.com/msgilligan> made their first contribution in cachix/install-nix-action#221 <https://redirect.github.com/cachix/install-nix-action/pull/221>

**Full Changelog**: https://github.com/cachix/install-nix-action/compare/v30...v31 <https://github.com/cachix/install-nix-action/compare/v30...v31>
</blockquote>

Commits

- `02a151a` <https://github.com/cachix/install-nix-action/commit/02a151ada4993995686f9ed4f1be7cfbb229e56f> Merge pull request #228 <https://redirect.github.com/cachix/install-nix-action/issues/228> from cachix/bump-nix
- `0660042` <https://github.com/cachix/install-nix-action/commit/066004291cc7638382c409f632f7e0b113fb4daa> nix: 2.26.2 -&gt; 2.26.3
- `e8dbd0c` <https://github.com/cachix/install-nix-action/commit/e8dbd0c99268f4acbb432e443018da10b7ed9bdc> docs: update readme with latest version
- `91a0719` <https://github.com/cachix/install-nix-action/commit/91a071959513ca103b54280ac0bef5b825791d4d> Merge pull request #226 <https://redirect.github.com/cachix/install-nix-action/issues/226> from Mic92/nix-update
- `d81eadf` <https://github.com/cachix/install-nix-action/commit/d81eadf041318952daecfb82fe8d7b4538067642> nix: 2.25.2 -&gt; 2.26.2
- `3d69a1d` <https://github.com/cachix/install-nix-action/commit/3d69a1d4d262a7fb63731d2bc0d081544705e3d5> Merge pull request #221 <https://redirect.github.com/cachix/install-nix-action/issues/221> from msgilligan/msgilligan/github-test-aarch64-linux
- `265a04a` <https://github.com/cachix/install-nix-action/commit/265a04a520d4a95357365b3a9c2e73135a8e9830> GitHub test.yml: add ubuntu-24.04-arm to matrix
- `89fd1e9` <https://github.com/cachix/install-nix-action/commit/89fd1e98db16430dad3d6595e0f6d30718059e4e> Merge pull request #220 <https://redirect.github.com/cachix/install-nix-action/issues/220> from cachix/fix-master-tests
- `a76df16` <https://github.com/cachix/install-nix-action/commit/a76df16350261308addb51d2386f28f5f0975987> ci: bump nixpkgs channel
- `a49b703` <https://github.com/cachix/install-nix-action/commit/a49b703498f43e1426a1b820f27cf12cad57143f> ci: fix act test
- Additional commits viewable in compare view <https://github.com/cachix/install-nix-action/compare/08dcb3a5e62fa31e2da3d490afc4176ef55ecd72...02a151ada4993995686f9ed4f1be7cfbb229e56f>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/install-nix-action&package-manager=github_actions&previous-version=30&new-version=31)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/390647
base-commit: 844ac1d72c1e68fdd0e8c99101e64bf67227060e
