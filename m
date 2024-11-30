From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moodle: 4.4.1 -> 4.4.3
Date: Sat, 30 Nov 2024 12:08:01 +0000
Message-ID: <334639.r2470894395@nixpkgs.nixlore.dev>
In-Reply-To: <334639@nixpkgs.nixlore.dev>
References: <334639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334639#pullrequestreview-2470894395
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes looks good and tests are passing. I'm going to merge this instead of the PR bumping to 4.5 because I prefer something with minimal diffs for backports. The move to PHP 8.3 is not needed but is fine on master (and needs to be done at some point).

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 334639`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- disko
- moodle

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
