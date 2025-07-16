From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflared: enable darwin tests
Date: Wed, 16 Jul 2025 18:33:51 +0000
Message-ID: <422487.c3079820348@nixpkgs.nixlore.dev>
In-Reply-To: <422487@nixpkgs.nixlore.dev>
References: <422487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422487#issuecomment-3079820348
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed some changes that disable some flaky tests on Darwin:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 422487`
Commit: `e34f36968e9bdc5b1a87bf6d2be7c2b7e3966e18`

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- cloudflared

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- cloudflared
