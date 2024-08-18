From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins/playground: remove parser query
Date: Sun, 18 Aug 2024 12:53:36 +0000
Message-ID: <334823.c2295252401@nixpkgs.nixlore.dev>
In-Reply-To: <334823@nixpkgs.nixlore.dev>
References: <334823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334823#issuecomment-2295252401
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the way I see it: either you use neovim < 0.10 and you need the plugin with its queries or you use neovim >= 0.10 in which case it's builtins and you dont need the plugin. Removing just the dependency breaks the first scenario so let's remove it altogether ?
