From: "Xaver106" <Xaver106@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_Vencord_1.8.9_=E2=86=92_1.9.0?=
Date: Fri, 21 Jun 2024 13:12:07 +0000
Message-ID: <321507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321507
X-GitHub-Login: Xaver106
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: vencord
- Latest released version: 1.9

- Current version on the unstable channel: 1.8.9
- Current version on the stable/release channel: 1.8.6

Vencord is currently broken in <1.9.0
So an update is needed

- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**

@FlafyDev @NotAShelf @Scrumplex

I tried the update script, but it failed with:
```console
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 14013    0 14013    0     0  71968      0 --:--:-- --:--:-- --:--:-- 71861
/run/user/1000/tmp.3RZSZyp6jJ ~/nixpkgs/pkgs/by-name/ve/vencord
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  4167  100  4167    0     0  16854      0 --:--:-- --:--:-- --:--:-- 16870
npm WARN using --force Recommended protections disabled.
npm WARN skipping integrity check for git dependency ssh://git@github.com/mattdesl/gifenc.git 
npm WARN deprecated inflight@1.0.6: This module is not supported, and leaks memory. Do not use it. Check out lru-cache if you want a good and tested way to coalesce async requests by a key value, which is much more comprehensive and powerful.
npm WARN deprecated source-map-url@0.4.1: See https://github.com/lydell/source-map-url#deprecated
npm WARN deprecated urix@0.1.0: Please see https://github.com/lydell/urix#deprecated
npm WARN deprecated rimraf@3.0.2: Rimraf versions prior to v4 are no longer supported
npm WARN deprecated @humanwhocodes/config-array@0.11.14: Use @eslint/config-array instead
npm WARN deprecated resolve-url@0.2.1: https://github.com/lydell/resolve-url#deprecated
npm WARN deprecated @humanwhocodes/object-schema@2.0.3: Use @eslint/object-schema instead
npm WARN deprecated glob@7.2.3: Glob versions prior to v9 are no longer supported
npm WARN deprecated source-map-resolve@0.5.3: See https://github.com/lydell/source-map-resolve#deprecated
npm WARN deprecated q@1.5.1: You or someone you depend on is using Q, the JavaScript Promise library that gave JavaScript developers strong feelings about promises. They can almost certainly migrate to the native JavaScript promise now. Thank you literally everyone for joining me in this bet against the odds. Be excellent to each other.
npm WARN deprecated 
npm WARN deprecated (For a CapTP with native promises, see @endo/eventual-send and @endo/captp)

added 445 packages, and audited 446 packages in 21s

79 packages are looking for funding
  run `npm fund` for details

4 high severity vulnerabilities

To address all issues possible (including breaking changes), run:
  npm audit fix --force

Some issues need review, and may require choosing
a different dependency.

Run `npm audit` for details.
node_modules/imurmurhash
node_modules/prelude-ls

[Left out the full list]

color-luminance
node_modules/commander
node_modules/eslint
node_modules/eslint-visitor-keys
esm
~/nixpkgs/pkgs/by-name/ve/vencord
error: getting status of '/home/xaver106/nixpkgs/pkgs/by-name/ve/vencord/default.nix': No such file or directory
error: getting status of '/home/xaver106/nixpkgs/pkgs/by-name/ve/vencord/default.nix': No such file or directory
error: getting status of '/home/xaver106/nixpkgs/pkgs/by-name/ve/vencord/default.nix': No such file or directory
update-source-version: error: Could not find attribute 'vencord'!
```
-----

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321507
