From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lunarvim: pinning neovim to 0.9.2 for compatibility
Date: Wed, 19 Jun 2024 21:27:41 +0000
Message-ID: <315186.c2179475940@nixpkgs.nixlore.dev>
In-Reply-To: <315186@nixpkgs.nixlore.dev>
References: <315186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315186#issuecomment-2179475940
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix here is not possible to merge, it doesn't scale. If every package referenced a previous versions of nixpkgs, you end up with 80k different evaluations. Either mark lunarvim as broken or use an unstable version (justified in this case IMO). 
The error referenced in the issue seemed related to an nvim-treesitter incompatibility. Maybe you just need to change that ?
