From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: fix urllib.parse module
Date: Mon, 13 Jan 2025 14:09:36 +0000
Message-ID: <372604.r2546725955@nixpkgs.nixlore.dev>
In-Reply-To: <372604@nixpkgs.nixlore.dev>
References: <372604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372604#pullrequestreview-2546725955
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me, thanks.
Looks like there is a fix in progress upstream: https://github.com/saltstack/salt/pull/66899

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 372604`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.pytest-testinfra
- python312Packages.pytest-testinfra.dist
- salt
- salt.dist

Reviewed-by: Flakebi <Flakebi@users.noreply.github.com>
