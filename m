From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Sat, 30 Mar 2024 00:05:10 +0000
Message-ID: <286822.c2027833586@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-2027833586
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix run .#luajitPackages.luarocks -- config` shows luarocks installs it in 5.1 (lua_module_path) even though it recognized a luajit interpreter. I dont know what is the correct behavior here, we should check with hisham or luajit folks. I just found https://stackoverflow.com/questions/6803582/luajit-not-seeing-rocks-installed-by-luarocks with no answer.
