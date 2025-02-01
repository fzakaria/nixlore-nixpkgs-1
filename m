From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] vigra: enable tests
Date: Sat, 01 Feb 2025 09:12:28 +0000
Message-ID: <377159.c2628869038@nixpkgs.nixlore.dev>
In-Reply-To: <377159@nixpkgs.nixlore.dev>
References: <377159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377159#issuecomment-2628869038
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 377159`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- digikam
- enblend-enfuse
- hugin
- saga
- vigra

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- digikam
- enblend-enfuse
- hugin
- saga
- vigra

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- saga

  :white_check_mark: 1 package built:

- vigra

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- saga

  :white_check_mark: 1 package built:

- vigra

---

`saga` is failing for darwin on release-24.11 already, so not a regression.
