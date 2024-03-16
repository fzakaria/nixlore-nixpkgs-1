From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] luajit: adjust defaults LUA_(C)PATH
Date: Sat, 16 Mar 2024 13:41:41 +0000
Message-ID: <286822.c2001990707@nixpkgs.nixlore.dev>
In-Reply-To: <286822@nixpkgs.nixlore.dev>
References: <286822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286822#issuecomment-2001990707
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so lua starts getting smarter with lua5_4 and doesn't add separators if there is nothing before or after `;;`. I've updated the tests to distinguish luajit_2_0 and luajit_2_1. We'll eventually have to remove the leading `;` from golden_LUA_PATH when testing with LUA_PATH != `;;` but that's ok for now.
