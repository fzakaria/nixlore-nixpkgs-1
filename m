From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nix-gc: Minor module fixups
Date: Sun, 21 Jan 2024 13:29:37 +0000
Message-ID: <282320.c1902630167@nixpkgs.nixlore.dev>
In-Reply-To: <282320@nixpkgs.nixlore.dev>
References: <282320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282320#issuecomment-1902630167
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought the same.

Looking at the example of the extraArgs option shows you why that is bash ;) and I am pretty sure people use it that way

Von: nikstur ***@***.***>
Gesendet: Sunday, 21 January 2024 14:18
An: NixOS/nixpkgs ***@***.***>
Cc: Janne Heß ***@***.***>; Author ***@***.***>
Betreff: Re: [NixOS/nixpkgs] nixos/nix-gc: Minor module fixups (PR #282320)

Is there a good reason why this calls exec and is wrapped in a bash script? Wouldn't it be better if it used ExecStart directly? Then we could save us this wrapping.

—
Reply to this email directly, view it on GitHub <https://github.com/NixOS/nixpkgs/pull/282320#issuecomment-1902626870> , or unsubscribe <https://github.com/notifications/unsubscribe-auth/ABF53R2GXQGROEKVLJCMWCTYPUISJAVCNFSM6AAAAABCDE33RSVHI2DSMVQWIX3LMV43OSLTON2WKQ3PNVWWK3TUHMYTSMBSGYZDMOBXGA> .
You are receiving this because you authored the thread.  <https://github.com/notifications/beacon/ABF53R3YRTVWPK7GS6ALJSDYPUISJA5CNFSM6AAAAABCDE33RSWGG33NNVSW45C7OR4XAZNMJFZXG5LFINXW23LFNZ2KUY3PNVWWK3TUL5UWJTTRM7EDM.gif> Message ID: ***@***.*** ***@***.***> >
