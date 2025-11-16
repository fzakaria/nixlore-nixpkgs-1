From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.gitsigns-nvim: missing `plugin` directory
Date: Sun, 16 Nov 2025 07:12:20 +0000
Message-ID: <407318.c3538185542@nixpkgs.nixlore.dev>
In-Reply-To: <407318@nixpkgs.nixlore.dev>
References: <407318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/407318#issuecomment-3538185542
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm, the author did merge Marc's fix almost instantly, and `.src` does contain `/plugin` now, but not the final drv. I wonder if [this section](https://github.com/lewis6991/gitsigns.nvim/blob/20ad4419564d6e22b189f6738116b38871082332/gitsigns.nvim-scm-1.rockspec#L32-L37) is to blame
