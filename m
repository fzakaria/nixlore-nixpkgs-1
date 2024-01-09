From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gocode: remove
Date: Tue, 09 Jan 2024 19:28:58 +0000
Message-ID: <279217.c1883653774@nixpkgs.nixlore.dev>
In-Reply-To: <279217@nixpkgs.nixlore.dev>
References: <279217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279217#issuecomment-1883653774
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rjpcasalino what build error do you get? I think the base of this PR is broken, I've cherry-picked the changes on top of master to build them. Or test with nixpkgs-review:

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- vimPlugins.YouCompleteMe
- vimPlugins.vim-go
- ycmd
