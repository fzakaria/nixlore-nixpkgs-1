From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] premake5: fix build on Darwin and aarch64 (linux & darwin)
Date: Sun, 04 May 2025 18:52:53 +0000
Message-ID: <403805.c2849365161@nixpkgs.nixlore.dev>
In-Reply-To: <403805@nixpkgs.nixlore.dev>
References: <403805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403805#issuecomment-2849365161
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 403805`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- otfcc
- zeroad
- zeroad-unwrapped

  :white_check_mark: 3 packages built:

- edopro
- premake5
- yojimbo
