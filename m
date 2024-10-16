From: "johnhamelink" <johnhamelink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsPackages.treesit-grammars.with-all-grammars doesn't seem to build/link in all grammars
Date: Wed, 16 Oct 2024 00:15:17 +0000
Message-ID: <348933.c2415379730@nixpkgs.nixlore.dev>
In-Reply-To: <348933@nixpkgs.nixlore.dev>
References: <348933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348933#issuecomment-2415379730
X-GitHub-Login: johnhamelink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also experienced this issue, particularly with markdown-inline. I was able to unstick myself by manually building and loading markdown-inline: https://git.sr.ht/~johnhamelink/nix/tree/master/item/home/modules/emacs/emacs.nix#L36 and in particular https://git.sr.ht/~johnhamelink/nix/tree/master/item/home/modules/emacs/src/treesitter-grammars/markdown-inline.nix#L17
