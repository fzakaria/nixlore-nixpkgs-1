From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.gitsigns-nvim: missing `plugin` directory
Date: Mon, 19 May 2025 12:22:57 +0000
Message-ID: <407318.c2890815432@nixpkgs.nixlore.dev>
In-Reply-To: <407318@nixpkgs.nixlore.dev>
References: <407318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407318#issuecomment-2890815432
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My linked PR does introduce a breaking change for `gitsigns-nvim`, because now it could be loaded automatically without explicitly doing so in the config. But that [seems to be intended](https://github.com/lewis6991/gitsigns.nvim/commit/6933beee338960b980b71372e948b6af501445c0)...
