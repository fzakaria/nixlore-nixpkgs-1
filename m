From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lua-language-server: 3.11.1 -> 3.12.0
Date: Sat, 02 Nov 2024 00:13:18 +0000
Message-ID: <352961.c2452743630@nixpkgs.nixlore.dev>
In-Reply-To: <352961@nixpkgs.nixlore.dev>
References: <352961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352961#issuecomment-2452743630
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After changing nothing to the previous environment it passes, looks like some tests are flaky.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 352961`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- lua-language-server
- lua51Packages.llscheck
- lua52Packages.llscheck
- lua53Packages.llscheck
- lua54Packages.llscheck
- luajitPackages.llscheck
- lunarvim
- vscode-extensions.sumneko.lua
