From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] textlint-rule-terminology: 5.0.0 -> 5.2.16
Date: Sun, 08 Dec 2024 14:47:10 +0000
Message-ID: <330533.c2526125925@nixpkgs.nixlore.dev>
In-Reply-To: <330533@nixpkgs.nixlore.dev>
References: <330533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330533#issuecomment-2526125925
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 330533`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- textlint-rule-terminology

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- textlint-rule-terminology

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- textlint-rule-terminology

---

but the tests fail with this:
```
Error
Failed to load packages

Stack trace
Error: Failed to load packages
    at loadCliDescriptor (/nix/store/s31zf76zg5h2c2zqaz08l1pji6y0dyck-textlint-14.3.0/lib/packages/textlint/lib/src/loader/CliLoader.js:44:15)
    at async loadDescriptor (/nix/store/s31zf76zg5h2c2zqaz08l1pji6y0dyck-textlint-14.3.0/lib/packages/textlint/lib/src/cli.js:24:27)
    at async Object.executeWithOptions (/nix/store/s31zf76zg5h2c2zqaz08l1pji6y0dyck-textlint-14.3.0/lib/packages/textlint/lib/src/cli.js:111:28)
```
