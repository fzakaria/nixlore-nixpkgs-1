From: "Logan-A" <Logan-A@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: 2.2.13 -> 2.2.15
Date: Mon, 03 Feb 2025 19:50:51 +0000
Message-ID: <378330.c2631929455@nixpkgs.nixlore.dev>
In-Reply-To: <378330@nixpkgs.nixlore.dev>
References: <378330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378330#issuecomment-2631929455
X-GitHub-Login: Logan-A
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Turns out there are two separate issues and https://git.do.srb2.org/STJr/SRB2/-/merge_requests/2628 fixes the 2nd but not the first. IPv6 can be enabled on the host but still fail.
> 
> Backtrace
> Joining an IPv6 server with it enabled also crashes the game for me (I can `ping` the same address just fine).
> 
> Backtrace
> Not a blocker, though.

the 1st case should be fixed by https://git.do.srb2.org/STJr/SRB2/-/merge_requests/2275
