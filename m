From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Wed, 06 Mar 2024 19:37:17 +0000
Message-ID: <286822.c1981649188@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-1981649188
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. see my latest issue for why LUA_PATH_DEFAULT should not be used for the envHook
2. as far as i can tell, `wrap.sh` is not part of the normal envHook, but instead is a separate thing. (it builds a lua interpreter with the given packages embedded into it, its not clear why this would be useful instead of just including those packages as dependencies, maybe it should be deprecated?)
