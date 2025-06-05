From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleet: 4.68.0 -> 4.68.1
Date: Thu, 05 Jun 2025 06:42:01 +0000
Message-ID: <414064.r2899052278@nixpkgs.nixlore.dev>
In-Reply-To: <414064@nixpkgs.nixlore.dev>
References: <414064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414064#pullrequestreview-2899052278
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Everything looks fine and OfBorg seems happy. I cannot reproduce the fleetctl build failure. Looking at upstream changes I do not see a particular reason for `fleetctl` to fail.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 414064`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fleet
- fleetctl

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
