From: "l1npengfih" <l1npengfih@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wsjtz: init at 2.7.0-rc7-1.43
Date: Tue, 07 Jan 2025 17:54:31 +0000
Message-ID: <367971.c2575905967@nixpkgs.nixlore.dev>
In-Reply-To: <367971@nixpkgs.nixlore.dev>
References: <367971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367971#issuecomment-2575905967
X-GitHub-Login: l1npengfih
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 package built:
wsjtz

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wsjtz

While it builds, the main `wsjtz` binary segfaults. I'm assuming this is an issue with the nix-shell, and not with the package.
