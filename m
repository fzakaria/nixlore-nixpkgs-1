From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lux-cli: init at 0.3.14, luaPackages.lux-lua: init at 0.1.0
Date: Mon, 05 May 2025 19:09:56 +0000
Message-ID: <404226.c2852069736@nixpkgs.nixlore.dev>
In-Reply-To: <404226@nixpkgs.nixlore.dev>
References: <404226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404226#issuecomment-2852069736
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I think this is where I found a different property that contained the correlating luaVersion in luajit in another PR... I'll try to find what property it was.
> 
> Should be fixed already. Lux installs luajit packages to a `jit` subdirectory and the mlua feature is `luajit`.

Ah, sorry. I see that was the force push before the comment.
