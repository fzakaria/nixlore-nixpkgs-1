From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: update on 2024-02-15
Date: Sat, 17 Feb 2024 00:16:56 +0000
Message-ID: <289040.c1949516947@nixpkgs.nixlore.dev>
In-Reply-To: <289040@nixpkgs.nixlore.dev>
References: <289040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289040#issuecomment-1949516947
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seem to have broken nixpkgs-unstable[-small], as it's throwing this when I attempt to build my system:
> error: Alias nvim-base16 is still in vim-plugins

Edit: may have to do with nixvim-doc generation, so scrap that if it's an issue in the downstream package
