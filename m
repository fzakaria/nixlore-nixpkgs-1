From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] formats.lua: init; types.luaInline: init
Date: Sun, 16 Mar 2025 15:53:38 +0000
Message-ID: <390120.c2727512390@nixpkgs.nixlore.dev>
In-Reply-To: <390120@nixpkgs.nixlore.dev>
References: <390120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390120#issuecomment-2727512390
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed some of the other formats return a `<format>.lib.mkRaw` function that serves a similar purpose to `lib.mkLuaInline`. Would it make sense to have a `<format>.lib.mkRaw` that is an alias for `lib.mkLuaInline`?
