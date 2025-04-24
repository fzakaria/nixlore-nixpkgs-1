From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.8.4 -> 0.8.5
Date: Thu, 24 Apr 2025 18:11:46 +0000
Message-ID: <401511.c2828487954@nixpkgs.nixlore.dev>
In-Reply-To: <401511@nixpkgs.nixlore.dev>
References: <401511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401511#issuecomment-2828487954
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401511`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jjui

### Reviewed points

  :white_check_mark: Correct: 14 | :grey_question: Not reviewed: 0 | :red_circle: Needs changes: 0
- [x] Package name [fits the guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-naming).
  - [x] Package version [fits the guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning).
  - [x] The commit text [fits the guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions).
  - [x] Package maintainers are notified.
    - The continuous integration system will make GitHub notify users based on the submitted changes, but it can happen that it misses some of the package maintainers.
  - [x] `meta` field information [fits the guidelines](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes) and contain the correct information:
    - [x] License can change with version updates, so it should be checked to match the upstream license.
    - [x] If the package has no maintainer, a maintainer must be set. This can be the update submitter or a community member that accepts to take maintainership of the package.
  - [x] The code contains no typos.
  - [x] The package builds locally on x86_64-linux.
  - [x] All executables run on x86_64-linux.
  - [x] All executables tested on x86_64-linux.
  - [x] All depending packages build.
  - [x] Patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed.
  - [x] Patches that are remotely available are fetched rather than vendored.

##### Possible improvements

I was waiting for the update bot (see the [update queue](https://nixpkgs-update-logs.nix-community.org/~supervisor/queue.html)) to update the package to not create unnecessary work for the commiters who will have to merge the PR manually now. It might be easier for these simple updates.

##### Comments

Looks good to me. Thanks for the update.
