From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snx-rs: 2.2.3 -> 2.9.0
Date: Fri, 24 Jan 2025 13:49:32 +0000
Message-ID: <376344.c2612575373@nixpkgs.nixlore.dev>
In-Reply-To: <376344@nixpkgs.nixlore.dev>
References: <376344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376344#issuecomment-2612575373
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 376344`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- snx-rs

### Reviewed points

  :white_check_mark: 12 | :grey_question: 1 | :red_circle: 1
- [x] Package name [fits the guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming).
  - [x] Package version [fits the guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning).
  - [ ] The commit text [fits the guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).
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

##### Comments

The package builds and runs, but I cannot test the functionality of the package.
