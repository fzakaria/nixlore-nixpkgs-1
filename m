From: "thegatesdev" <thegatesdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: add support for compiling with Caddy modules (plugins)
Date: Thu, 14 Nov 2024 14:22:58 +0000
Message-ID: <317881.c2476483045@nixpkgs.nixlore.dev>
In-Reply-To: <317881@nixpkgs.nixlore.dev>
References: <317881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317881#issuecomment-2476483045
X-GitHub-Login: thegatesdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the great amount of work already done on this!

I wanted to note that certain plugins [like FrankenPHP](https://frankenphp.dev/docs/compile/) will require more setup to get working.
In case of FrankenPHP, it requires PHP (built with some extra flags) to be installed in order to compile.
See [this gist](https://gist.github.com/thegatesdev/016fbce6a176b43f0de02890f25a9b37) for how I got it building using xcaddy (excuse the workarounds for go module downloading, I didn't find a solution for that before).

I'm definitely interested in this, I wanted to build caddy with plugins for my weak VPS, turned out to be alot of trouble.
