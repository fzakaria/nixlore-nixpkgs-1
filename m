From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.nvim-treesitter: pin to stable release
Date: Fri, 26 Jan 2024 14:58:27 +0000
Message-ID: <283190.c1912205430@nixpkgs.nixlore.dev>
In-Reply-To: <283190@nixpkgs.nixlore.dev>
References: <283190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283190#issuecomment-1912205430
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

treesitter evolves fast so it's kinda hard to track. My understanding is that
1/ nvim-treesitter will evolve towards the nvim-lspconfig model, aka just a collection of grammars (no utility/extra lua library)
2/ there is a release only when breaking changes happen. so master should work with 0.9.5 else there would be a 0.9.5 ? @clason is that correct ?
