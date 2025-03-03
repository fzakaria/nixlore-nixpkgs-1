From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libzim: Add upstream icu76 compat patch, kiwix: 2.3.1-unstable-2024-02-20 -> 2.4.1, libkiwix: 13.1.0 -> 14.0.0
Date: Mon, 03 Mar 2025 21:53:15 +0000
Message-ID: <385849.c2695646726@nixpkgs.nixlore.dev>
In-Reply-To: <385849@nixpkgs.nixlore.dev>
References: <385849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385849#issuecomment-2695646726
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 385849`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- kiwix-tools

  :white_check_mark: 4 packages built:

- goldendict-ng
- kiwix
- libkiwix
- libzim
```
Found CMake: NO
Run-time dependency kiwix found: NO (tried pkgconfig)
meson.build:21:15: ERROR: Dependency "kiwix" not found, tried pkgconfig
```
