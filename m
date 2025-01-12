From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc: 1.39.0 -> 1.40.0
Date: Sun, 12 Jan 2025 23:23:15 +0000
Message-ID: <365462.c2585961185@nixpkgs.nixlore.dev>
In-Reply-To: <365462@nixpkgs.nixlore.dev>
References: <365462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365462#issuecomment-2585961185
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 365462`

---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- btdu
- cheesecutter
- dstep
- dtools
- dub
- gtkd
- inochi-creator
- inochi-session
- ldc
- ldc.include
- literate
- luneta
- onedrive
- onedrive.doc
- onedrive.man
- onedrivegui
- onedrivegui.dist
- rund
- sambamba
- serve-d
- tilix

---
### `aarch64-darwin`

  :fast_forward: 2 packages marked as broken and skipped:

- inochi-creator
- inochi-session

  :x: 2 packages failed to build:

- dtools
- serve-d

  :white_check_mark: 8 packages built:

- dstep
- dub
- gtkd
- ldc
- ldc.include
- literate
- luneta
- rund

I guess we could mark dtools as broken on `aarch64-darwin` as I am getting the same error when building with LDC 1.39.0
