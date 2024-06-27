From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mumble: unpin protobuf
Date: Thu, 27 Jun 2024 00:25:46 +0000
Message-ID: <322756.c2192834378@nixpkgs.nixlore.dev>
In-Reply-To: <322756@nixpkgs.nixlore.dev>
References: <322756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322756#issuecomment-2192834378
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested that it still builds (under non-musl).
I did not test the functionality but it would surprise me a lot if it would break because archlinux is also building mumble against latest (27.x) protobuf.

Jun 27, 2024 2:19:15 AM Felix Singer ***@***.***>:

> 
> Did you test this before? The VM tests are failing.
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/322756#issuecomment-2192828463], or unsubscribe[https://github.com/notifications/unsubscribe-auth/AURNSZJVRDDTKI4XL54AXYDZJNLADAVCNFSM6AAAAABJ6XHHE2VHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDCOJSHAZDQNBWGM].
> You are receiving this because you authored the thread.
> [Tracking image][https://github.com/notifications/beacon/AURNSZKOLR55SNBCWARDOGDZJNLADA5CNFSM6AAAAABJ6XHHE2WGG33NNVSW45C7OR4XAZNMJFZXG5LFINXW23LFNZ2KUY3PNVWWK3TUL5UWJTUCWPUC6.gif]
>
