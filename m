From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cup
Date: Mon, 26 May 2025 13:56:54 +0000
Message-ID: <410427.c2909848088@nixpkgs.nixlore.dev>
In-Reply-To: <410427@nixpkgs.nixlore.dev>
References: <410427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410427#issuecomment-2909848088
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just looked into the package and it seems slightly non-trivial to build. The package requires bun and the rust toolchain.

If you like yourself a good challenge and would like to take a swing: you would need to create 2 derivations, one for the rust build (main) and one child derivation for the bun build. Since there isn't a "bun" builder or fetcher in nixpkgs (don't quote me on this), you may need to create a 3. Fixed output derivation for the fetcher
