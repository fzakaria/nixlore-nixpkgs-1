From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/2]_mpvScripts.{blacklistExtensions,_seekTo}:_unstable-?= =?utf-8?q?2022-10-02_=E2=86=92_2023-11-25?=
Date: Mon, 04 Dec 2023 18:57:38 +0000
Message-ID: <272108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272108
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

In `mpv/scripts/occivink.nix`:
- ~~added custom `updateScript`~~
  somehow got `common-updater-scripts` to cope with this kind of factored-out drvs
- ran `updateScript`, updating from `unstable-2022-10-02` to `2023-11-25`
  fix a bug in `blacklistExtensions`, breaking the `remove_files_without_extension` option


## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested `updateScript`
- [x] Tested compilation of all affected packages
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).


---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/272108
base-commit: 7132428502b376e4e8b6298a0bad0d48a6e5336d
