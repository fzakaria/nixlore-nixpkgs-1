From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydrus: 595 -> 598
Date: Sun, 08 Dec 2024 16:04:34 +0000
Message-ID: <356543.c2526196679@nixpkgs.nixlore.dev>
In-Reply-To: <356543@nixpkgs.nixlore.dev>
References: <356543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356543#issuecomment-2526196679
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 356543`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hydrus
- hydrus.doc

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- hydrus
- hydrus.doc

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- hydrus
- hydrus.doc

---

build failure on darwin could be sandbox related:
```
       >   File "/nix/store/7c494qcmh62av43zsxr3wvzh8hcpy1vl-python3-3.12.7/lib/python3.12/socket.py", line 850, in create_connection
       >     sock.connect(sa)
       > PermissionError: [Errno 1] Operation not permitted
       >
       > ----------------------------------------------------------------------
       > Ran 1 test in 1.012s
       >
       > FAILED (errors=1)
       > This was version 598
```
