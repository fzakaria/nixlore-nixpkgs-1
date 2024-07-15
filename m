From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-lint: 24.2.2 -> 24.7.0
Date: Mon, 15 Jul 2024 18:25:00 +0000
Message-ID: <325795.r2178385280@nixpkgs.nixlore.dev>
In-Reply-To: <325795@nixpkgs.nixlore.dev>
References: <325795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325795#pullrequestreview-2178385280
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 325795` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- ansible-navigator (python312Packages.ansible-navigator)
- ansible-navigator.dist (python312Packages.ansible-navigator.dist)

  2 packages built:

- ansible-lint
- ansible-lint.dist

The ansible-navigator builds were failing on master with 404s on master, so presumably unrelated.

Otherwise tested working.

Reviewed-by: nevivurn <nevivurn@users.noreply.github.com>
