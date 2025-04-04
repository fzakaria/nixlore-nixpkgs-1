From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Fri, 04 Apr 2025 21:11:17 +0000
Message-ID: <395991.c2779738145@nixpkgs.nixlore.dev>
In-Reply-To: <395991@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#issuecomment-2779738145
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The current neovim wrapper doesn't ignore rtp scripts (plugin/ftplugin/...) in `$XDG_CONFIG_HOME/$NVIM_APPNAME`, so it isn't pure anyway.

That's fair, would be nice to refactor it a bit to make the impurity more controlled.
