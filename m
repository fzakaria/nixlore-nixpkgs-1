From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] slackdump: 2.6.0 -> 2.6.1
Date: Wed, 01 Jan 2025 19:03:36 +0000
Message-ID: <369572.c2567113858@nixpkgs.nixlore.dev>
In-Reply-To: <369572@nixpkgs.nixlore.dev>
References: <369572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369572#issuecomment-2567113858
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369572`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slackdump

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- slackdump

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- slackdump

---

Those darwin failures look like sandbox related build failures.
