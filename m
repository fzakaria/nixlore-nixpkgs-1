From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lazy.vim
Date: Sun, 25 Aug 2024 12:13:57 +0000
Message-ID: <337228.c2308808019@nixpkgs.nixlore.dev>
In-Reply-To: <337228@nixpkgs.nixlore.dev>
References: <337228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337228#issuecomment-2308808019
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

note that lazy.nvim resets the packpath which might conflict which nix installed vim plugins so you may have to tweak the default lazy.nvim config. If you search `lazy.nvim nixpkgs` you will find many results.
