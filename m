From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kulala-nvim: init at 2024-09-30
Date: Mon, 09 Sep 2024 14:07:41 +0000
Message-ID: <332758.c2338228540@nixpkgs.nixlore.dev>
In-Reply-To: <332758@nixpkgs.nixlore.dev>
References: <332758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332758#issuecomment-2338228540
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`withPlugins (p: [ p.http ])` just returns `nvim-treesitter` with `nvim-treesitter-parsers.http` in `nvim-treesitter.dependencies`, so just add `nvim-treesitter-parsers.http` and treesitter in dependencies and it will be safe
