From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccze: 0.2.1-2 -> 0.2.1-8, move to by-name
Date: Tue, 19 Nov 2024 17:13:43 +0000
Message-ID: <354257.r2446113780@nixpkgs.nixlore.dev>
In-Reply-To: <354257@nixpkgs.nixlore.dev>
References: <354257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354257#pullrequestreview-2446113780
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff lgtm.
binary works with eg `cat whatever | nix run .#ccze`
nixpkgs-review is also fine:
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 354257`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- airgeddon
- ccze
- hollywood

---
### `aarch64-darwin`

Reviewed-by: nim65s <nim65s@users.noreply.github.com>
