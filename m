From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yazi: quote paths, use `lib.getExe'`
Date: Fri, 07 Feb 2025 22:15:11 +0000
Message-ID: <380092.r2602964616@nixpkgs.nixlore.dev>
In-Reply-To: <380092@nixpkgs.nixlore.dev>
References: <380092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380092#pullrequestreview-2602964616
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `~/.config/yazi/init.lua` hasn't changed, it was only plugins changing from `init.lua` to `main.lua`.. I verified changing my `init.lua` to `main.lua` and nothing loads. But, if you have init.lua for plugins you get the deprecation message from yazi.
