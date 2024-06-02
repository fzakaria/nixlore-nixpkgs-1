From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.luarocks: generate luarocks as well
Date: Sun, 02 Jun 2024 21:48:42 +0000
Message-ID: <316221.c2144032082@nixpkgs.nixlore.dev>
In-Reply-To: <316221@nixpkgs.nixlore.dev>
References: <316221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316221#issuecomment-2144032082
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remembered it failed during a test, maybe because of the background builds going on. I've just run `nix-build -A vimPlugins.haskell-tools-nvim` on this branch and it passed. Merging after confirmation that it solves @mrcjkb 's issue
