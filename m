From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [Backport release-24.11] lib.extendMkDerivation: init
Date: Tue, 18 Mar 2025 12:21:43 +0000
Message-ID: <390950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390950
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Bot~Human-based backport to `release-24.11`, triggered by a ~label~ [comment in #389635](https://github.com/NixOS/nixpkgs/pull/234651#issuecomment-2727161451).

* [x] Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).
  * Even as a non-commiter, if you find that it is not acceptable, leave a comment.

The merge conflicts were a result of `nixfmt` being applied on `lib` and the evolution of the Nixpkgs manual's `redirects.json` functionality. Nothing major.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested using [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) and [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/390950
base-commit: b7c1d1b1c6d5f005c108086b7f447ed95eaf1833
