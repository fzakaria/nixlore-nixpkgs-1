From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.programs.neovim: add vimdiffAlias option
Date: Wed, 22 Nov 2023 15:34:59 +0000
Message-ID: <266117.c1822999119@nixpkgs.nixlore.dev>
In-Reply-To: <266117@nixpkgs.nixlore.dev>
References: <266117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266117#issuecomment-1822999119
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

neovim made the choice to remove vimdiff to make things simpler, I see no point of reintroducing the complexity in nixpkgs. What for ? nvim -d is the same number of characters, syntax doesn't change. you can add yourself a vimdiff executable or `nvim -d`
