From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: disable tests on darwin
Date: Fri, 11 Oct 2024 02:14:58 +0000
Message-ID: <347769.c2406406032@nixpkgs.nixlore.dev>
In-Reply-To: <347769@nixpkgs.nixlore.dev>
References: <347769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347769#issuecomment-2406406032
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 347769`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- lua-language-server
- lua51Packages.llscheck
- luaPackages.llscheck (lua52Packages.llscheck)
- lua53Packages.llscheck
- lua54Packages.llscheck
- luajitPackages.llscheck
- lunarvim
- vscode-extensions.sumneko.lua

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- lua-language-server
- lua51Packages.llscheck
- luaPackages.llscheck (lua52Packages.llscheck)
- lua53Packages.llscheck
- lua54Packages.llscheck
- luajitPackages.llscheck
- lunarvim

---
### `x86_64-darwin`

  :white_check_mark: 7 packages built:

- lua-language-server
- lua51Packages.llscheck
- luaPackages.llscheck (lua52Packages.llscheck)
- lua53Packages.llscheck
- lua54Packages.llscheck
- luajitPackages.llscheck
- lunarvim

---
### `aarch64-darwin`

  :white_check_mark: 7 packages built:

- lua-language-server
- lua51Packages.llscheck
- luaPackages.llscheck (lua52Packages.llscheck)
- lua53Packages.llscheck
- lua54Packages.llscheck
- luajitPackages.llscheck
- lunarvim
