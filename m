From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: 0-nightly-2025-06-11 -> 0-nightly-2025-06-21
Date: Sat, 21 Jun 2025 15:32:02 +0000
Message-ID: <418649.c2993637257@nixpkgs.nixlore.dev>
In-Reply-To: <418649@nixpkgs.nixlore.dev>
References: <418649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418649#issuecomment-2993637257
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFK so haven't tested but did remotely run nixpkgs-review. No idea why AArch64 Darwin is building nixpkgs-manual for this but I think we can ignore that. So far looking good.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 418649`
Commit: `30efbcdcf899134abb471ac8ebd67d88558a990d`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ruffle

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- nixpkgs-manual

  :white_check_mark: 1 package built:

- ruffle
