From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setools: refactor
Date: Fri, 21 Feb 2025 10:37:44 +0000
Message-ID: <383882.c2674192105@nixpkgs.nixlore.dev>
In-Reply-To: <383882@nixpkgs.nixlore.dev>
References: <383882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383882#issuecomment-2674192105
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 383882`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- selinux-python
- selinux-sandbox

  :white_check_mark: 2 packages built:

- setools
- setools.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- selinux-python
- selinux-sandbox

  :white_check_mark: 2 packages built:

- setools
- setools.dist

Build errors match #369417, which are resolved by #381014, which targets staging.
