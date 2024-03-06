From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 22:51:04 +0000
Message-ID: <286822.c1981990775@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-1981990775
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes and also to have ;; work correctly. 

what do you mean by "correctly"

i'm not advocating for wrapping lua, i'm advocating for setting PREFIX for luajit and LUA_ROOT for lua5

we only need to patch it to find its own system libraries, other modules will be located by the envHook
