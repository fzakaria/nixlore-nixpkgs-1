From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pnpm: 9.12.1 -> 9.12.2
Date: Tue, 29 Oct 2024 11:04:47 +0000
Message-ID: <349093.c2443907567@nixpkgs.nixlore.dev>
In-Reply-To: <349093@nixpkgs.nixlore.dev>
References: <349093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349093#issuecomment-2443907567
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running a diff for example on the old and new `astro-language-server.pnpmDeps`, shows only a file name change, file content is the same:
> 
> ```
> Only in /nix/store/mbawgip8msszvjkqhsjnhv0bwxj89cqv-astro-language-server-pnpm-deps/v3/files/8a: 4e547ef22ddf054acadfe74ec7e8a083af03d7fdfe918fcf0b41d155f0e3163c58f94097e4fffeffa628ded2de364f9620d0208bbe7e5ac9c01073c374aa26
> Only in /nix/store/kn62rkbq14mkah57sadr3kzc58hn8dm4-astro-language-server-pnpm-deps/v3/files/8a: 4e547ef22ddf054acadfe74ec7e8a083af03d7fdfe918fcf0b41d155f0e3163c58f94097e4fffeffa628ded2de364f9620d0208bbe7e5ac9c01073c374aa26-exec
> ```


But is it possible for us to at least "fixup" them to something simpler, so it doesn't matter?

Or is this completely happening in upstream servers and we don't have any control of it?
