From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: disallow packaging plugins that are already in luaPackages
Date: Fri, 24 Jan 2025 13:46:33 +0000
Message-ID: <376370.c2612569329@nixpkgs.nixlore.dev>
In-Reply-To: <376370@nixpkgs.nixlore.dev>
References: <376370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376370#issuecomment-2612569329
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also curious how many of the checks ran on these because I still have to figure out why sometimes the checkHook doesn't run on luaPackages built as neovim plugins
