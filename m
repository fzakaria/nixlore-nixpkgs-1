From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grayjay: init at 5
Date: Sat, 08 Mar 2025 05:04:28 +0000
Message-ID: <368427.r2668929791@nixpkgs.nixlore.dev>
In-Reply-To: <368427@nixpkgs.nixlore.dev>
References: <368427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368427#pullrequestreview-2668929791
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you for your patience. I only have one nit remaining, which is that I believe the last commit message should be:

    grayjay: init at 5

as per [pkgs/README.md#commit-conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions) and with the updated version. (Probably should also update the PR title, but that doesn't really matter as much.)

I am assuming by this point this has felt like a tiring experience and I am sorry to have to throw another nit at you, but the contributing guidelines are what they are. (And even if they weren't, obviously it would be confusing if it said 4 in the commit message.)

That said, I think this is good to go as soon as that's done.

Crossing my fingers.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368427`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- grayjay
- nixpkgs-manual

Reviewed-by: jchv <jchv@users.noreply.github.com>
