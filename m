From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moondeck-buddy: init at 1.6.3
Date: Tue, 21 Jan 2025 22:19:04 +0000
Message-ID: <375287.c2605855499@nixpkgs.nixlore.dev>
In-Reply-To: <375287@nixpkgs.nixlore.dev>
References: <375287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375287#issuecomment-2605855499
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR will close https://github.com/NixOS/nixpkgs/issues/354802.

Building & working for me.

The derivation in that thread has a postPatch in there. Should that be included in this PR?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 375287`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- moondeck-buddy
