From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vim-emacs-bindings: init at 2016-10-07
Date: Thu, 22 Aug 2024 16:57:57 +0000
Message-ID: <267414.c2305228654@nixpkgs.nixlore.dev>
In-Reply-To: <267414@nixpkgs.nixlore.dev>
References: <267414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267414#issuecomment-2305228654
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, use rebase instead of merge

```sh
git reset --hard HEAD~1 # deletes your merge commit
git rebase upstream/master
