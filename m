From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: update on 2025-07-09
Date: Thu, 10 Jul 2025 13:48:14 +0000
Message-ID: <423869.c3057534341@nixpkgs.nixlore.dev>
In-Reply-To: <423869@nixpkgs.nixlore.dev>
References: <423869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423869#issuecomment-3057534341
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `vimPlugins.wtf-nvim` and `vimPlugins.vim-markdown-composer` are not passing anymore. They are regressions.

Ok my bad.
First, I meant `wtf-nvim` and `advanced-git-search-nvim` (not `vim-markdown-composer` which is indeed failing on `master` too).
Second, these two have been fixed by your latest push.
