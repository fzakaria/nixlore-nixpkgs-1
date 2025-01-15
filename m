From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ruby-grpc:_Only_apply_the_GCC_14_patch_if_it?= =?utf-8?q?=E2=80=99s_not_upstream?=
Date: Wed, 15 Jan 2025 07:35:11 +0000
Message-ID: <368732.c2591835598@nixpkgs.nixlore.dev>
In-Reply-To: <368732@nixpkgs.nixlore.dev>
References: <368732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368732#issuecomment-2591835598
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 368732`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vagrant

darwin seems like it's been broken for a while:
https://hydra.nixos.org/job/nixpkgs/trunk/vagrant.aarch64-darwin

current breakage is due to to a vendored zlib which fails to compile with `clang-19`.
