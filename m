From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Mon, 27 Jan 2025 09:01:43 +0000
Message-ID: <287236.c2615181803@nixpkgs.nixlore.dev>
In-Reply-To: <287236@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#issuecomment-2615181803
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have fixed the tests (I did some incompatible changes to the module on the way), but even though I've added option rename, the manual still doesn't build:
> 
> https://github.com/NixOS/nixpkgs/blob/c65c0c24c0b1fe683cea50f1c32893304cf0b1f7/nixos/modules/services/networking/netbird.nix#L75-L77

seems like there is some (actually quite a lot, just not AS relevant as this one) precedent to removing & editing old release notes:
https://github.com/NixOS/nixpkgs/commit/e3812e187592c866349630cc097c786b353130c7#diff-9538c800780031db3dfa7746f5a36fbbc895c60fdc896385bedd36940927427dL79-L81
