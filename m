From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_telescope:_0.10.1_=E2=86=92_0.11?=
Date: Sun, 11 May 2025 17:10:29 +0000
Message-ID: <406082.r2831452673@nixpkgs.nixlore.dev>
In-Reply-To: <406082@nixpkgs.nixlore.dev>
References: <406082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406082#pullrequestreview-2831452673
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs. Could you also move to `finalAttrs` and remove `with lib;`?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 406082`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- telescope

Reviewed-by: dtomvan <dtomvan@users.noreply.github.com>
