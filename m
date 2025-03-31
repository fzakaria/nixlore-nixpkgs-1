From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.rdbtools: init at 0.1.15
Date: Mon, 31 Mar 2025 19:30:29 +0000
Message-ID: <393135.c2767202862@nixpkgs.nixlore.dev>
In-Reply-To: <393135@nixpkgs.nixlore.dev>
References: <393135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393135#issuecomment-2767202862
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmh, it looks like the more canonical way would be to  squash  most packaging code to `pkgs/development/python-modues`, and replace `pkgs/development/tools/rdbtools/default.nix`  with a small `toPythonApplication` stub in `pkgs/by-name`.

I'll update this PR accordingly.
