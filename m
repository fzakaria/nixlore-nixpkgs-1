From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddnet: use mold over ld.gold
Date: Fri, 11 Dec 2026 15:20:48 +0000
Message-ID: <600261.r6301277550@nixpkgs.nixlore.dev>
In-Reply-To: <600261@nixpkgs.nixlore.dev>
References: <600261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600261#pullrequestreview-6301277550
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or we can set `FUSE_LD` to point to the default linker? No good reason to use mold either.
