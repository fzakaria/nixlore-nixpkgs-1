From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors when loading RCDT provided by rPackages.RCDT
Date: Wed, 25 Sep 2024 19:59:53 +0000
Message-ID: <344213.c2375139928@nixpkgs.nixlore.dev>
In-Reply-To: <344213@nixpkgs.nixlore.dev>
References: <344213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344213#issuecomment-2375139928
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't know because I can't reproduce the rgl segfault either.

BTW, the X connection in --pure shell can be restored if you keep the display and xauthority variables. Like so:
`nix-shell --pure --keep DISPLAY --keep XAUTHORITY -p 'radianWrapper.override{packages = [ rPackages.rgl ];}'`

(or rWrapper)
