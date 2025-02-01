From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ente-auth: 4.2.8 -> 4.3.2
Date: Sat, 01 Feb 2025 09:33:15 +0000
Message-ID: <377430.r2588304068@nixpkgs.nixlore.dev>
In-Reply-To: <377430@nixpkgs.nixlore.dev>
References: <377430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377430#pullrequestreview-2588304068
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested the update script and the package, works well and LGTM, thanks for automating git deps!

Also I just noticed in 4.3.1 they bumped flutter to 3.27, but it was reverted in 4.3.2 to 3.24. No changes needed about that in this PR, but keep an eye out for it in the future.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 377430`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- ente-auth
- ente-auth.debug
- ente-auth.pubcache

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
