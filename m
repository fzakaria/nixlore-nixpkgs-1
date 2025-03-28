From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.grug-far-nvim: init at 20250304
Date: Fri, 28 Mar 2025 15:19:21 +0000
Message-ID: <387099.c2761673382@nixpkgs.nixlore.dev>
In-Reply-To: <387099@nixpkgs.nixlore.dev>
References: <387099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387099#issuecomment-2761673382
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird that it fails on `vimPlugins` and not `luaPackages`...  I feel like I saw that before with `fzf-lua` or something

Does it just need an override to add `__darwinAllowLocalNetworking = true;` ?
