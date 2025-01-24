From: "friedow" <friedow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-typescript-plugin: init at 2.2.0
Date: Fri, 24 Jan 2025 14:17:43 +0000
Message-ID: <374299.c2612639314@nixpkgs.nixlore.dev>
In-Reply-To: <374299@nixpkgs.nixlore.dev>
References: <374299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374299#issuecomment-2612639314
X-GitHub-Login: friedow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry that I'm late here. I think this does not need to be packaged separately in nixpkgs since `@vue/typescript-plugin` is a dependency of `@vue/language-server`. Thus, you can access `@vue/typescript-pluging` through the `vue-language-server` package.

It is done in nixvim this way: https://github.com/nix-community/nixvim/blob/16f92ff8a6fe3681a8286e377054296c585935f4/plugins/lsp/language-servers/default.nix#L167 and this actually was the intention behind packaging `vue-language-server`.
