From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: astro-lsp
Date: Wed, 06 Dec 2023 11:28:21 +0000
Message-ID: <270992.c1842687156@nixpkgs.nixlore.dev>
In-Reply-To: <270992@nixpkgs.nixlore.dev>
References: <270992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270992#issuecomment-1842687156
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `@` makes it impossible to search.
You can use it with `nix shell nixpkgs#"nodePackages.@astrojs/language-server"`.
