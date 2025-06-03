From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.mkRenamedOptionModule: does not handle `mkForce` priority
Date: Tue, 03 Jun 2025 12:14:07 +0000
Message-ID: <369491.c2934956875@nixpkgs.nixlore.dev>
In-Reply-To: <369491@nixpkgs.nixlore.dev>
References: <369491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369491#issuecomment-2934956875
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the underlying function [`doRename`](https://github.com/NixOS/nixpkgs/blob/e8bb3205d73007fb23d41644e2cd8f7b6f30a321/lib/modules.nix#L1752) has to be changed instead.
