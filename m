From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omnisharp-roslyn: 1.39.12 -> 1.39.13
Date: Wed, 01 Jan 2025 11:41:21 +0000
Message-ID: <369820.r2526840391@nixpkgs.nixlore.dev>
In-Reply-To: <369820@nixpkgs.nixlore.dev>
References: <369820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369820#pullrequestreview-2526840391
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## x86_64-linux

Tested a few LSP features on the binary, works well!

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 369820`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- omnisharp-roslyn

Package tests pass.

## aarch64-linux

(not running nixpkgs-review due to lack of ram)

![2025-01-01_12-34](https://github.com/user-attachments/assets/75cc2afe-6363-49e2-8884-3db202226ecd)

Package tests pass.

## {x86_64,aarch64}-darwin

I can't test it, but judging by the aarch64-linux build is now passing, probably this does too.

@ofborg build omnisharp-roslyn

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
