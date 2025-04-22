From: "yuyuyureka" <yuyuyureka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchYarnBerryDeps: init
Date: Tue, 22 Apr 2025 06:19:47 +0000
Message-ID: <399404.c2820185962@nixpkgs.nixlore.dev>
In-Reply-To: <399404@nixpkgs.nixlore.dev>
References: <399404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399404#issuecomment-2820185962
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pgadmin4 should be handled by nix-update

22 Apr 2025 08:07:46 Florian ***@***.***>:

> 
> ***@***.**** requested changes on this pull request.
> 
> Just deleting the pgadmin update script (which does not only update the yarn hash) isn't ok. Either ask me how we can migrate it, or try to remove the yarn specific parts. But blandly deleting it is IMHO not ok!
> Also I would wish for more details about your deep changes into the yarn ecosystem (preferably also as docs) and an entry into release docs.
> 
> —
> Reply to this email directly, view it on GitHub[https://github.com/NixOS/nixpkgs/pull/399404#pullrequestreview-2782857814], or unsubscribe[https://github.com/notifications/unsubscribe-auth/BOHJVHG5G2SXTRLTPQRST4322XMDBAVCNFSM6AAAAAB3KDFIUCVHI2DSMVQWIX3LMV43YUDVNRWFEZLROVSXG5CSMV3GSZLXHMZDOOBSHA2TOOBRGQ].
> You are receiving this because you authored the thread.
> [Tracking image][https://github.com/notifications/beacon/BOHJVHG5FXILKODGHR6LBQ322XMDBA5CNFSM6AAAAAB3KDFIUCWGG33NNVSW45C7OR4XAZNRKB2WY3CSMVYXKZLTORJGK5TJMV32UY3PNVWWK3TUL5UWJTVF34FFM.gif]
>
