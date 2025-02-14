From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnstap: init at 0.4.0
Date: Fri, 14 Feb 2025 21:37:22 +0000
Message-ID: <379552.c2660319183@nixpkgs.nixlore.dev>
In-Reply-To: <379552@nixpkgs.nixlore.dev>
References: <379552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379552#issuecomment-2660319183
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 379552`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dnstap

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dnstap

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- dnstap

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- dnstap

---

from the darwin builds:
```
link: golang.org/x/net/internal/socket: invalid reference to syscall.recvmsg
```
consider marking it broken on darwin
