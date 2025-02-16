From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.fzf-lua: add tests
Date: Sun, 16 Feb 2025 14:21:37 +0000
Message-ID: <382459.c2661454736@nixpkgs.nixlore.dev>
In-Reply-To: <382459@nixpkgs.nixlore.dev>
References: <382459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382459#issuecomment-2661454736
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>    nvim-web-devicons not matching what's expected for the README.md file in UI

the one I repackaged this WE asa lua package https://luarocks.org/modules/nvim-tree/nvim-web-devicons might be too old ? 
The file structure https://github.com/nvim-tree/nvim-web-devicons/blob/master/lua/nvim-web-devicons/default/icons_by_file_extension.lua differs for instance. 


>  fd returning 2 extra files

which ones ? I am of hte opinion of not making "perfect" be in the way of "better". It's cool you are adding tests. We dont have to have it perfect on first merge. You could remove the extra files that cause problem and  improve later from there (as long as it's commented).
