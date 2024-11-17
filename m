From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.11-dnspython-2.6.1
Date: Sun, 17 Nov 2024 21:25:18 +0000
Message-ID: <356803.c2481589546@nixpkgs.nixlore.dev>
In-Reply-To: <356803@nixpkgs.nixlore.dev>
References: <356803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356803#issuecomment-2481589546
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only difference I see from your build system to mine is the Darwin version (mine is 24.0.0) and nix (2.24.10).
Does `nix-build -A python312Packages.dns` yield a different response?
Maybe some other @NixOS/darwin-maintainers has an idea?
