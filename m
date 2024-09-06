From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zed Editor package can't use language servers
Date: Fri, 06 Sep 2024 13:37:30 +0000
Message-ID: <309662.c2334079304@nixpkgs.nixlore.dev>
In-Reply-To: <309662@nixpkgs.nixlore.dev>
References: <309662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309662#issuecomment-2334079304
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @niklaskorz
> 
> Here are the steps that I am doing: 1: Clone the latest nixpkgs 2: Run `nix build .#zed-editor` (I also tried nix build .#zed-editor.fhs) 3: Run zed via `./result/bin/zed ` 4: Open my rust based project, using zed `Ctrl+o` option
> 
> I get a similar error that I described before

Can you try removing your custom LSP path config and then run `zed-editor.fhs` again?
