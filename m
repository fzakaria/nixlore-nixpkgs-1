From: "zevisert" <zevisert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetryPlugins.poetry-plugin-migrate: init at 0.1.1
Date: Thu, 06 Mar 2025 19:38:38 +0000
Message-ID: <387698.c2704776770@nixpkgs.nixlore.dev>
In-Reply-To: <387698@nixpkgs.nixlore.dev>
References: <387698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387698#issuecomment-2704776770
X-GitHub-Login: zevisert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first contribution, I'm not sure if I did enough testing - but I did read the contribution guide. I force pushed to format the added file with `nixfmt`. 

I did run `nix-build -A poetryPlugins.poetry-plugin-migrate` from my branch. I suppose I can now run `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"` as well
