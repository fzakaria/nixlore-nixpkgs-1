From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.dkjson: 2.6-1 -> 2.7-1
Date: Fri, 12 Apr 2024 15:13:02 +0000
Message-ID: <303608.r1997580981@nixpkgs.nixlore.dev>
In-Reply-To: <303608@nixpkgs.nixlore.dev>
References: <303608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303608#pullrequestreview-1997580981
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

the risk is that it breaks on next update because of nix-prefetch-url bug or sthg. The pb we've had is odd. Anyway I hope I can bump luarocks-nix to use SRI before next update, which could help workaround the potential bug :s

Reviewed-by: teto <teto@users.noreply.github.com>
