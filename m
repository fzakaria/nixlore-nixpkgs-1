From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] whisper-cpp: 1.7.2 -> 1.7.5
Date: Mon, 07 Apr 2025 19:37:05 +0000
Message-ID: <382394.c2784441085@nixpkgs.nixlore.dev>
In-Reply-To: <382394@nixpkgs.nixlore.dev>
References: <382394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382394#issuecomment-2784441085
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 382394`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- whisper-cpp
- whisper-cpp-vulkan

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- whisper-cpp
- whisper-cpp-vulkan

Ran with: `nixpkgs-review pr --systems linux 382394 --eval local --post-result`

This is weird, I'm able to build `whisper-cpp` with `nix-build -A whisper-cpp` without an issue? I guess `linux` arg messed it up
