From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datasette: fix failing app on aarch64-darwin
Date: Tue, 14 Jan 2025 14:09:43 +0000
Message-ID: <367389.r2549823310@nixpkgs.nixlore.dev>
In-Reply-To: <367389@nixpkgs.nixlore.dev>
References: <367389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367389#pullrequestreview-2549823310
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Can confirm that this fixes the issue for me on linux and the binary runs again.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367389`

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- datasette (python312Packages.datasette)
- datasette.dist (python312Packages.datasette.dist)
- python311Packages.datasette
- python311Packages.datasette-publish-fly
- python311Packages.datasette-publish-fly.dist
- python311Packages.datasette-template-sql
- python311Packages.datasette-template-sql.dist
- python311Packages.datasette.dist
- python312Packages.datasette-publish-fly
- python312Packages.datasette-publish-fly.dist
- python312Packages.datasette-template-sql
- python312Packages.datasette-template-sql.dist

Reviewed-by: ShaddyDC <ShaddyDC@users.noreply.github.com>
