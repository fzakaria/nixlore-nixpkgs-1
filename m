From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.lsp-mode: Add option to compile with plist support
Date: Thu, 18 Jan 2024 14:45:05 +0000
Message-ID: <281707.r1829852615@nixpkgs.nixlore.dev>
In-Reply-To: <281707@nixpkgs.nixlore.dev>
References: <281707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281707#pullrequestreview-1829852615
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we just always set `LSP_USE_PLISTS` for simplicity?  Are there any disadvantages?
