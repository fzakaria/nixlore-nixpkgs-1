From: "Niols" <Niols@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] topiary: 0.3.0 -> 0.5.1
Date: Sat, 14 Dec 2024 09:52:31 +0000
Message-ID: <359145.c2543032214@nixpkgs.nixlore.dev>
In-Reply-To: <359145@nixpkgs.nixlore.dev>
References: <359145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2543032214
X-GitHub-Login: Niols
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, it definitely looks related. I still don't see what circumstances change that make some machines end up encoding those files in BE, though.

14 Dec 2024 06:10:39 Yuriy Taraday ***@***.***>:

> 
> I think this could be the reason: https://github.com/ocaml/dune/blob/main/.gitattributes#L6 - Git has to process these files after checking them out.
> I’m not sure why it would produce different results on different file systems though. Does Git mix up settings for file names with the ones for the content?..
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/359145#issuecomment-2542824242], or unsubscribe[https://github.com/notifications/unsubscribe-auth/ABNFOWUBRDBXBOU3ZQM7FGL2FO4U3AVCNFSM6AAAAABSPCBFK6VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDKNBSHAZDIMRUGI].
> You are receiving this because you commented.
> [Tracking image][https://github.com/notifications/beacon/ABNFOWSI5UDKJEGWBFWPNFL2FO4U3A5CNFSM6AAAAABSPCBFK6WGG33NNVSW45C7OR4XAZNMJFZXG5LFINXW23LFNZ2KUY3PNVWWK3TUL5UWJTUXSBVTE.gif]
>
