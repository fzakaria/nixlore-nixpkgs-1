From: "3pleX-dev" <3pleX-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: gpsd (socket path)
Date: Fri, 28 Mar 2025 14:13:32 +0000
Message-ID: <393480.c2761489450@nixpkgs.nixlore.dev>
In-Reply-To: <393480@nixpkgs.nixlore.dev>
References: <393480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393480#issuecomment-2761489450
X-GitHub-Login: 3pleX-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Right - that means you're on nixpkgs [1750f3c](https://github.com/NixOS/nixpkgs/commit/1750f3c1c89488e2ffdd47cab9d05454dddfb734)
> 

Okay cool, thanks
> No problem at all!

❤ 
> So, I just tried on [1750f3c](https://github.com/NixOS/nixpkgs/commit/1750f3c1c89488e2ffdd47cab9d05454dddfb734), and I'm still getting a difference. This means there's something that is similar on your machine and on Hydra (our CI system), that is different on my machine. Perhaps you could have a quick look what part of the build generates `/run/%s%s.sock` or `/var/run/%s%s.sock`, that might give us a hint?

so I tried to output the logs of the build to a file to search for `.sock` but there was no match
