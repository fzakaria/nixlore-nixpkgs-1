From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add Darwin support, bump to 0.45.8
Date: Sun, 19 Jan 2025 16:18:42 +0000
Message-ID: <374944.c2600928790@nixpkgs.nixlore.dev>
In-Reply-To: <374944@nixpkgs.nixlore.dev>
References: <374944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374944#issuecomment-2600928790
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 374944`

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- code-cursor
```
cursor> Running phase: unpackPhase
cursor> unpacking source archive /nix/store/vgic83w12w5d40fc84my9bj4y45pvp4h-Cursor-200.44.11-20--20Build-20250103fqxdt5u9z-x64.dmg
cursor> unpacker produced multiple directories
error: builder for '/nix/store/xpd7zv5prfmz3aq5hr4j8nrfwj5x0pxn-cursor-0.44.11.drv' failed with exit code 1;
       last 3 log lines:
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/vgic83w12w5d40fc84my9bj4y45pvp4h-Cursor-200.44.11-20--20Build-20250103fqxdt5u9z-x64.dmg
       > unpacker produced multiple directories
       For full logs, run 'nix log /nix/store/xpd7zv5prfmz3aq5hr4j8nrfwj5x0pxn-cursor-0.44.11.drv'.
```
