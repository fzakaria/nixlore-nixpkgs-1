From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Make ec2 tests a channel blocker
Date: Wed, 01 Apr 2026 22:32:50 +0000
Message-ID: <365623.c4173353437@nixpkgs.nixlore.dev>
In-Reply-To: <365623@nixpkgs.nixlore.dev>
References: <365623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365623#issuecomment-4173353437
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 365623 --additional-package nixosTests.ec2-image --additional-package nixosTests.ec2-userdata`
Commit: `c5d4a896c5043f15ae78e69237e6406ec31186c0`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 tests built:

- nixosTests.ec2-image
- nixosTests.ec2-userdata
