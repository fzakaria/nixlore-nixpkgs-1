From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shader-slang: 2025.3.1 -> 2025.4
Date: Sun, 02 Feb 2025 17:16:14 +0000
Message-ID: <377433.c2629477639@nixpkgs.nixlore.dev>
In-Reply-To: <377433@nixpkgs.nixlore.dev>
References: <377433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377433#issuecomment-2629477639
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 377433`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- shader-slang
- shader-slang.debug
- shader-slang.dev
- shader-slang.doc

### Reviewed points

  :white_check_mark: 13 | :grey_question: 1 | :red_circle: 0
- [x] Package name [fits the guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming).
  - [x] Package version [fits the guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning).
  - [x] The commit text [fits the guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).
  - [x] Package maintainers are notified.
    - The continuous integration system will make GitHub notify users based on the submitted changes, but it can happen that it misses some of the package maintainers.
  - [x] `meta` field information [fits the guidelines](https://github.com/NixOS/nixpkgs/edit/master/pkgs/README.md#meta-attributes) and contain the correct information:
    - [x] License can change with version updates, so it should be checked to match the upstream license.
    - [x] If the package has no maintainer, a maintainer must be set. This can be the update submitter or a community member that accepts to take maintainership of the package.
  - [x] The code contains no typos.
  - [x] The package builds locally on x86_64-linux.
  - [x] All executables run on x86_64-linux.
  - [ ] All executables tested on x86_64-linux.
  - [x] All depending packages build.
  - [x] Patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed.
  - [x] Patches that are remotely available are fetched rather than vendored.

##### Possible improvements

There is already version [v2025.4](https://github.com/shader-slang/slang/releases/tag/v2025.4) in the upstream repo.

##### Comments

Building for x86_64-linux works. I have not tested the package, only checked that the binaries run.
