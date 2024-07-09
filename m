From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: OpenUSD
Date: Tue, 09 Jul 2024 08:14:33 +0000
Message-ID: <325663.c2216904238@nixpkgs.nixlore.dev>
In-Reply-To: <325663@nixpkgs.nixlore.dev>
References: <325663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325663#issuecomment-2216904238
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably. Sip4 has explicitly disabled python 3.12, though I don't know why: https://github.com/NixOS/nixpkgs/commit/544c197eb80505155ceea67aac87af9f217f7310
There's some related discussion for cura in https://github.com/NixOS/nixpkgs/issues/186570

It looks like both the packaged version of cura and sip4 are pretty old. Maybe it's worth removing them from whatever depends on them if that's simple.
