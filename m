From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtbase: fix plugin loading through symlinks
Date: Sat, 19 Oct 2024 19:08:35 +0000
Message-ID: <349457.c2424148945@nixpkgs.nixlore.dev>
In-Reply-To: <349457@nixpkgs.nixlore.dev>
References: <349457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349457#issuecomment-2424148945
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone waiting for this to land, a workaround is to repackage the plugin to not use symlinks, with `cp -r --dereference`. See this for an example for fcitx5:

https://github.com/dramforever/config/commit/1f3030741ed1d3f6a0af1b61cfa0016083917b58
