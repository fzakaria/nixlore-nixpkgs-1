From: "reinitd" <reinitd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lunarvim:vim-illuminate internal error
Date: Sun, 14 Sep 2025 21:13:27 +0000
Message-ID: <394302.c3289906542@nixpkgs.nixlore.dev>
In-Reply-To: <394302@nixpkgs.nixlore.dev>
References: <394302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394302#issuecomment-3289906542
X-GitHub-Login: reinitd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still happening. WSL2

NVIM v0.11.4
Build type: RelWithDebInfo
LuaJIT 2.1.1753364724

**Edit**
> Lunarvim is only stable against neovim 0.9.5. There's an open ticket to update the neovim dependency, no timeline to fix. last update to main was rougly a year ago.
...
> Might be time to jump to a different vim distro.

Yea, no one is maintaining Lunarvim anymore.
Only solutions I see is to downgrade nvim, or better yet, make your own nvim config.
The next best drop-in replacement for LV that I've found is [AstroNvim](https://github.com/AstroNvim/AstroNvim). Still actively maintained, last commit and release was 3 days ago at the time of posting this.
