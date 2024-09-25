From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmake: 2.9.4 -> 2.9.5
Date: Wed, 25 Sep 2024 04:03:36 +0000
Message-ID: <343185.c2372868733@nixpkgs.nixlore.dev>
In-Reply-To: <343185@nixpkgs.nixlore.dev>
References: <343185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343185#issuecomment-2372868733
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wineee If you DO NOT want to use the submodules in xmake repo to build it (which is totally correct, just like the author of xmake did for [Homebrew](https://github.com/Homebrew/homebrew-core/blob/b71e1c0d34c8057fd869e7f5877b4fdde7699038/Formula/x/xmake.rb)), please at least add `broken = true` to `xmake`. They are not well-tested and only available on your environment. And you should not add `xmake-core-sv` to Nixpkgs, because there is already `libsv`. Leave them in your NUR.
