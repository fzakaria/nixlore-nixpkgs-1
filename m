From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 4d-minesweeper: fix package name
Date: Thu, 25 Apr 2024 12:43:42 +0000
Message-ID: <306763.c2077093419@nixpkgs.nixlore.dev>
In-Reply-To: <306763@nixpkgs.nixlore.dev>
References: <306763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306763#issuecomment-2077093419
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, it works when you do `nix run nixpkgs#4d-minesweeper` or build the attr but it doesn't work when used in Nix code (i.e. `nix-shell -p 4d-minesweeper`).

I'm not a big fan of the `_` naming; isn't there a better way? I.e. `minesweeper-4d`?
