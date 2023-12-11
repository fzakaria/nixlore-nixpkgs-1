From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump actions/labeler from 4.3.0 to 5.0.0
Date: Mon, 11 Dec 2023 11:31:57 +0000
Message-ID: <273526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273526
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [actions/labeler](https://github.com/actions/labeler) from 4.3.0 to 5.0.0.

Release notes
*Sourced from actions/labeler's releases <https://github.com/actions/labeler/releases>.*
<blockquote>
<h2>v5.0.0</h2>
<h2>What's Changed</h2>
This release contains the following breaking changes:

- The ability to apply labels based on the names of base and/or head branches was added (#186 <https://redirect.github.com/actions/labeler/issues/186> and #54 <https://redirect.github.com/actions/labeler/issues/54>). The match object for changed files was expanded with new combinations in order to make it more intuitive and flexible (#423 <https://redirect.github.com/actions/labeler/issues/423> and #101 <https://redirect.github.com/actions/labeler/issues/101>). As a result, the configuration file structure was significantly redesigned and is not compatible with the structure of the previous version. Please read the action documentation <https://github.com/actions/labeler/tree/main#pull-request-labeler> to find out how to adapt your configuration files for use with the new action version.
- The bug related to the `sync-labels` input was fixed (#112 <https://redirect.github.com/actions/labeler/issues/112>). Now the input value is read correctly.
- By default, `dot` input is set to `true`. Now, paths starting with a dot (e.g. `.github`) are matched by default.
- Version 5 of this action updated the runtime to Node.js 20 <https://docs.github.com/en/actions/creating-actions/metadata-syntax-for-github-actions#runs-for-javascript-actions>. All scripts are now run with Node.js 20 instead of Node.js 16 and are affected by any breaking changes between Node.js 16 and 20.

For more information, please read the action documentation <https://github.com/actions/labeler/tree/main#pull-request-labeler>.
<h2>New Contributors</h2>

- `@​joshdales` <https://github.com/joshdales> made their first contribution in actions/labeler#203 <https://redirect.github.com/actions/labeler/pull/203>
- `@​dusan-trickovic` <https://github.com/dusan-trickovic> made their first contribution in actions/labeler#626 <https://redirect.github.com/actions/labeler/pull/626>
- `@​sungh0lim` <https://github.com/sungh0lim> made their first contribution in actions/labeler#630 <https://redirect.github.com/actions/labeler/pull/630>
- `@​TrianguloY` <https://github.com/TrianguloY> made their first contribution in actions/labeler#629 <https://redirect.github.com/actions/labeler/pull/629>

**Full Changelog**: https://github.com/actions/labeler/compare/v4...v5.0.0 <https://github.com/actions/labeler/compare/v4...v5.0.0>
<h2>v5.0.0-beta.1</h2>
<h2>What's Changed</h2>
In scope of this beta release, the structure of the configuration file (`.github/labeler.yml`) was changed from
<pre lang="yml">`LabelName:
- any:
  - changed-files: ['list', 'of', 'globs']
  - base-branch: ['list', 'of', 'regexps']
  - head-branch: ['list', 'of', 'regexps']
- all:
  - changed-files: ['list', 'of', 'globs']
  - base-branch: ['list', 'of', 'regexps']
  - head-branch: ['list', 'of', 'regexps']
`</pre>
to
<pre lang="yml">`LabelName:
- any:
  - changed-files:
    - AnyGlobToAnyFile: ['list', 'of', 'globs']
    - AnyGlobToAllFiles: ['list', 'of', 'globs']
    - AllGlobsToAnyFile: ['list', 'of', 'globs']
    - AllGlobsToAllFiles: ['list', 'of', 'globs']
  - base-branch: ['list', 'of', 'regexps']
  - head-branch: ['list', 'of', 'regexps']
- all:
  - changed-files:
    - AnyGlobToAnyFile: ['list', 'of', 'globs']
    - AnyGlobToAllFiles: ['list', 'of', 'globs']
    - AllGlobsToAnyFile: ['list', 'of', 'globs']
&lt;/tr&gt;&lt;/table&gt;
`</pre>
</blockquote>
... (truncated)

Commits

- `8558fd7` <https://github.com/actions/labeler/commit/8558fd74291d67161a8a78ce36a881fa63b766a9> Merge pull request #709 <https://redirect.github.com/actions/labeler/issues/709> from actions/v5.0.0-beta
- `000ca75` <https://github.com/actions/labeler/commit/000ca75fe6c5838c790ca73b764419065c1594a6> Merge pull request #700 <https://redirect.github.com/actions/labeler/issues/700> from MaksimZhukov/apply-suggestions-and-update-docume...
- `cb66c2f` <https://github.com/actions/labeler/commit/cb66c2f0788d382da1dabd06a094c0bc6ed3e26a> Update dist
- `9181355` <https://github.com/actions/labeler/commit/9181355e36dc8e434c93ba5aaa33f699c4162f38> Apply suggestions for the beta vesrion and update the documentation
- `efe4c1c` <https://github.com/actions/labeler/commit/efe4c1c90edf0ec238b5ee13e66e1abcbbe7446e> Merge pull request #699 <https://redirect.github.com/actions/labeler/issues/699> from MaksimZhukov/update-node-runtime-and-dependencies
- `c0957ad` <https://github.com/actions/labeler/commit/c0957ad7c30fb0638e275122d51df2330459854a> Run Prettier
- `8dc8d18` <https://github.com/actions/labeler/commit/8dc8d1842f2f3ed1cf6f4190490ad02e0a755f0c> Update Node.js version in reusable workflows
- `d0d0bbe` <https://github.com/actions/labeler/commit/d0d0bbebfbe119c8403a0e2724c5fa5b555c78b9> Update documentation
- `1375c42` <https://github.com/actions/labeler/commit/1375c42512e0b855687040307d6dcaf403da9a4e> 5.0.0
- `ab7411e` <https://github.com/actions/labeler/commit/ab7411ec21ea67102994adc0fa01b3f5cf63509f> Change version of Node.js runtime to node20
- Additional commits viewable in compare view <https://github.com/actions/labeler/compare/ac9175f8a1f3625fd0d4fb234536d26811351594...8558fd74291d67161a8a78ce36a881fa63b766a9>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=actions/labeler&package-manager=github_actions&previous-version=4.3.0&new-version=5.0.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/273526
base-commit: 233c8de4c92c4243f93702f0a0679c68f9bfa23b
