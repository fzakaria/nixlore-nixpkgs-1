From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: quote paths, use `lib.getExe'`
Date: Sat, 08 Feb 2025 17:59:28 +0000
Message-ID: <380092.c2645877959@nixpkgs.nixlore.dev>
In-Reply-To: <380092@nixpkgs.nixlore.dev>
References: <380092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380092#issuecomment-2645877959
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know Nix well, so I might be wrong, but `initLua` seems to refer to the user's own `init.lua` file, i.e., `~/.config/yazi/init.lua`, not the plugin's `init.lua` like `~/.config/yazi/plugins/foo.yazi/init.lua`.
> 
> [sxyazi/yazi#2168](https://github.com/sxyazi/yazi/pull/2168) only changes the plugin's entry file, not the user's.

Okay so I was right originally. Started doubting myself lol
