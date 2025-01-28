From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: don't build generated plugins on hydra
Date: Tue, 28 Jan 2025 12:46:00 +0000
Message-ID: <377508.c2618905015@nixpkgs.nixlore.dev>
In-Reply-To: <377508@nixpkgs.nixlore.dev>
References: <377508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377508#issuecomment-2618905015
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is your opinion @teto ?

Disabling building is something I've thought about in the past, as I found the process wasteful. It has become more of an issue now that there is more activity on the nixpkgs vim side. It would be nice to still be able to build more complex neovim plugins (the ones with dependencies, so maybe all those `buildNeovimPlugin`).

How is one supposed to run a nixpkgs-review if the plugins are not built either ?

> This also allows us to merge big rebuilds, where each rebuild is fairly simple, to master without delaying next branch update by a few hours (see https://github.com/NixOS/nixpkgs/pull/368843#issuecomment-2564770782)

This is IMO a weak argument. We can wait a few hours/days. I suspect each contributor here runs his own fork of nixpkgs.
I am more sympathetic to the hydra argument.
