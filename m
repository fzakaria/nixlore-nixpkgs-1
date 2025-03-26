From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.10.4 -> 0.11.0
Date: Wed, 26 Mar 2025 15:34:15 +0000
Message-ID: <393390.c2754851100@nixpkgs.nixlore.dev>
In-Reply-To: <393390@nixpkgs.nixlore.dev>
References: <393390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393390#issuecomment-2754851100
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran `:checkhealth` for my setup and it went on fine.

> cool ! could you install the zsh completion as well please ? [neovim/neovim@`master`/contrib/zsh-completion.zsh](https://github.com/neovim/neovim/blob/master/contrib/zsh-completion.zsh?rgh-link-date=2025-03-26T13%3A26%3A44Z)

Is this file superior to [this ZSH distributed file](https://gitlab.com/zsh-org/zsh/-/blob/67d4bf5bb936a5b95160410b4790f2bf4113c75f/Completion/Unix/Command/_vim)? I think not. I wonder why upstream decided to maintain that by themselves.
