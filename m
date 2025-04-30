From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] embree: 4.3.3 -> 4.4.0
Date: Wed, 30 Apr 2025 07:49:29 +0000
Message-ID: <401927.c2841111483@nixpkgs.nixlore.dev>
In-Reply-To: <401927@nixpkgs.nixlore.dev>
References: <401927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401927#issuecomment-2841111483
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401927 --package blendfarm`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- blendfarm

#

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401927 --package blender-hip --package blender`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- blender
- blender-hip

#

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401927 --package python312Packages.openusd`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- python312Packages.openusd

#

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 401927 --package python313Packages.openusd`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- python313Packages.openusd

---

@SuperSandro2000 I was able to build the 5 previously failing packages individually using `nixpkgs-review --package PACKAGE`.
