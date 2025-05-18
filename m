From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: remove unneeded dependencies
Date: Sun, 18 May 2025 19:15:11 +0000
Message-ID: <407724.r2849068798@nixpkgs.nixlore.dev>
In-Reply-To: <407724@nixpkgs.nixlore.dev>
References: <407724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407724#pullrequestreview-2849068798
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff seems fine at a glance. Tested on amd64 Linux+X11, amd64 Linux+Wayland and aarch64 Darwin and seems to work fine. No particular notes.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 407724`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ruffle

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- ruffle

Reviewed-by: jchv <jchv@users.noreply.github.com>
