From: "adminy" <adminy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] surrealdb: 2.0.2 -> 2.2.0
Date: Mon, 17 Feb 2025 10:07:36 +0000
Message-ID: <382512.c2662630045@nixpkgs.nixlore.dev>
In-Reply-To: <382512@nixpkgs.nixlore.dev>
References: <382512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382512#issuecomment-2662630045
X-GitHub-Login: adminy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @NotAShelf 

For formatter I used the newer command version:
```bash
nix shell nixpkgs/nixos-unstable#nixfmt-rfc-style --command nixfmt pkgs/by-name/su/surrealdb/package.nix
```
as nix-shell could not find nixpkgs channel for me.
