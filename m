From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovim-require-check-hook: auto discover modules to require
Date: Sat, 09 Nov 2024 13:34:11 +0000
Message-ID: <352277.c2466216972@nixpkgs.nixlore.dev>
In-Reply-To: <352277@nixpkgs.nixlore.dev>
References: <352277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352277#issuecomment-2466216972
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looked into some failures, so here are edge-cases to handle I found:
> 
> 
> 
> - No `init.lua`, let's try to require all files that are in `lua/` without `stop_on_first_success` (see `adwaita-nvim`)
> 
> - File is `plugin/*.lua` instead of `lua/*.lua` (see `ai-vim`)
> 
> - (will continue)
> 
> 
> 
> I looked over some of the failures and added missing dependencies, see my progress [here](https://github.com/PerchunPak/nixpkgs/tree/neovimRequireCheck).

Thanks for looking into it more. I haven't looked at this more since I've been in ZHF mode so it's very appreciated. I'll try making those tweaks to see how it improves the situation.
