From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.consul: 1.7.1 -> 1.9.0
Date: Sat, 12 Dec 2026 18:10:16 +0000
Message-ID: <581789.c7657150010@nixpkgs.nixlore.dev>
In-Reply-To: <581789@nixpkgs.nixlore.dev>
References: <581789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581789#issuecomment-7657150010
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no way to test the build on aarch64-darwin, but according to the logs, the previous build failed with
```
PermissionError: [Errno 1] Operation not permitted (while attempting to bind on address ('127.0.0.1', 0))
```
So I set `__darwinAllowLocalNetworking = true`. Maybe someone can check if it helps.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `7f6b41b103e9053b0afb483fc14430fda621ba89`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- patroni
- python313Packages.consul
- python314Packages.consul
