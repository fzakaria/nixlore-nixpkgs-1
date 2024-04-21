From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/bookstack: conflicting types for appKeyFile
Date: Sun, 21 Apr 2024 01:21:33 +0000
Message-ID: <305566.c2067834328@nixpkgs.nixlore.dev>
In-Reply-To: <305566@nixpkgs.nixlore.dev>
References: <305566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305566#issuecomment-2067834328
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't use a string, it complains that it has to be a path.

Apr 20, 2024 6:47:44 PM éclairevoyant ***@***.***>:

> 
> you shouldn't be using a path here, use a string instead
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/issues/305566#issuecomment-2067816137], or unsubscribe[https://github.com/notifications/unsubscribe-auth/ALEG4APREVH2X2RGEVYZG4TY6L5BNAVCNFSM6AAAAABGQRWXVWVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMZDANRXHAYTMMJTG4].
> You are receiving this because you authored the thread.
> [Tracking image][https://github.com/notifications/beacon/ALEG4AI7LLC7ZW4JSL7WHO3Y6L5BNA5CNFSM6AAAAABGQRWXVWWGG33NNVSW45C7OR4XAZNMJFZXG5LFINXW23LFNZ2KUY3PNVWWK3TUL5UWJTT3IBPMS.gif]
>
