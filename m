From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mokuro: 0.2.1 -> 0.2.2
Date: Sun, 09 Feb 2025 12:51:38 +0000
Message-ID: <380446.c2646256945@nixpkgs.nixlore.dev>
In-Reply-To: <380446@nixpkgs.nixlore.dev>
References: <380446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380446#issuecomment-2646256945
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe using [`versionCheckHook`](https://nixos.org/manual/nixpkgs/unstable/#versioncheckhook) would be a way to notice runtime errors?

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380446`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- mokuro
- mokuro.dist
