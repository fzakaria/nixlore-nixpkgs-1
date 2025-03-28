From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinact: 1.2.2 -> 2.2.0
Date: Fri, 28 Mar 2025 02:17:26 +0000
Message-ID: <393843.r2724088407@nixpkgs.nixlore.dev>
In-Reply-To: <393843@nixpkgs.nixlore.dev>
References: <393843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393843#pullrequestreview-2724088407
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

---

Upstream keeps MIT license in this major version updates.

It does not add new files in results.
```console
> tree
.
└── bin
    └── pinact

2 directories, 1 file
```
It looks like no major regression since v1.2.2.
(New feature `--check` looks not working for me, however it is another problem.)

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 393843`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pinact

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- pinact

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- pinact

Reviewed-by: kachick <kachick@users.noreply.github.com>
