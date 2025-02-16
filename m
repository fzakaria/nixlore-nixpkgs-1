From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] surrealdb: 2.0.2 -> 2.2.0
Date: Sun, 16 Feb 2025 12:41:27 +0000
Message-ID: <382512.c2661414672@nixpkgs.nixlore.dev>
In-Reply-To: <382512@nixpkgs.nixlore.dev>
References: <382512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382512#issuecomment-2661414672
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will also want to format via `nixfmt`.

```bash
nix-shell -p nixfmt-rfc-style --run "nixfmt pkgs/by-name/su/surrealdb/package.nix"
```

That should calm the formatter CI.
