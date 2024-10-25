From: "AtilaSaraiva" <AtilaSaraiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_bin: version 1.11 pkg mode not working
Date: Fri, 25 Oct 2024 00:52:51 +0000
Message-ID: <350590.c2436589728@nixpkgs.nixlore.dev>
In-Reply-To: <350590@nixpkgs.nixlore.dev>
References: <350590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/350590#issuecomment-2436589728
X-GitHub-Login: AtilaSaraiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dont think this is the case given I tested with an empty .julia folder
too in a clean environment. I also tested outside NixOS while just using
nix and the same error popped up.

Em qui., 24 de out. de 2024 às 15:23, Tom McLaughlin <
***@***.***> escreveu:

> I think this kind of thing can happen when you have preexisting stuff in
> ~/.julia (or some environment variables like JULIA_DEPOT_PATH,
> JULIA_PROJECT, etc.)
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/350590#issuecomment-2436362173>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AHBHMNOGZEBA5M7XOCSLJGDZ5FQO5AVCNFSM6AAAAABQNUL6X6VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDIMZWGM3DEMJXGM>
> .
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>

--
Átila
