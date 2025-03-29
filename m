From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] code-cursor: 0.45.14 -> 0.47.8
Date: Sat, 29 Mar 2025 18:41:37 +0000
Message-ID: <393609.c2764040874@nixpkgs.nixlore.dev>
In-Reply-To: <393609@nixpkgs.nixlore.dev>
References: <393609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393609#issuecomment-2764040874
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the update @sarahc
> 
> I am wondering if you have experience using 0.47.* series? 

You're welcome. I haven't used it beyond a bit of testing, but the [forum comments](https://forum.cursor.com/search?q=0.47.) seem positive.

Remember that you can always try it temporarily with `nix-shell -p code-cursor` or roll back to your previous build thanks to nix.

Also, the Cursor team wisely split their releases into "stable" and "rolling". Stable releases have been well-tested; we're only updating to the latest stable.
