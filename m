From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yarnConfigHook fails on Darwin, works on Linux if HOME is not writable
Date: Mon, 23 Dec 2024 09:26:56 +0000
Message-ID: <367586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367586
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Error is:
```
Executing yarnConfigHook
yarn config v1.22.22
warning Skipping preferred cache folder "/tmp/home/Library/Caches/Yarn" because it is not writable.
warning Selected the next writable cache folder in the list, will be "/private/tmp/nix-build-yao-pkg-6.1.1.drv-0/.yarn-cache-352".
error Error: EACCES: permission denied, open '/tmp/home/.yarnrc'
info Visit https://yarnpkg.com/en/docs/cli/config for documentation about this command.
```
## Steps To Reproduce

1. Try to build e.g. #362297

I have seen this in lots of packages.

## Expected behavior

Should just work.

## Screenshots

## Additional context

## Metadata

## Notify maintainers

none listed

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/367586
