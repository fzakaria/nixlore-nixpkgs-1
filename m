From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boring: init at 0.11.4
Date: Wed, 04 Jun 2025 01:50:41 +0000
Message-ID: <413480.r2894606372@nixpkgs.nixlore.dev>
In-Reply-To: <413480@nixpkgs.nixlore.dev>
References: <413480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413480#pullrequestreview-2894606372
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM 👍

---
```console
> nix-build --pure --attr pkgs.boring.passthru.tests
/nix/store/20gwyj98rv55ddaxmc39nhb6fc3ylssk-boring-0.11.4-test-version
```
---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 413480`
Commit: `78c34e97c66149fa8266cf83e668b7e296e1d4cc`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- boring

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- boring

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- boring

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- boring

Reviewed-by: kachick <kachick@users.noreply.github.com>
