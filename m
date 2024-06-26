From: "Thiago-Assis-T" <Thiago-Assis-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: go-1.22.4 with [Musl]
Date: Wed, 26 Jun 2024 22:34:25 +0000
Message-ID: <322760.c2192729287@nixpkgs.nixlore.dev>
In-Reply-To: <322760@nixpkgs.nixlore.dev>
References: <322760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322760#issuecomment-2192729287
X-GitHub-Login: Thiago-Assis-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is still a rather low quality bug report.
> 
>     * what nixpkgs version are you building from? your metadata shows both a 24.05 and 23.11 version being present on your system
> 
>     * what _attribute_ is exactly failing to build? this can be slightly difficult to figure out but helps immensely. if you can not figure it out, provide your full system config which pulls in the broken dependency instead.
> 
> 
> It happens that I can tell that from the context that this would happen when building the attribute `pkgsMusl.go_1_22` from nixpkgs commit [72f92f5](https://github.com/NixOS/nixpkgs/commit/72f92f567f50917f0f5c12c1a94dbaeb5a012074), but ideally you would provide this information to make the life of the person who is looking into your issue in their free time easier.
> 
> You should also add some indication of the musl (e.g. `pkgsMusl.` or `[musl]` to the issue title, because otherwise the go maintainers will get a heart attack when they see this in their notifications ;)

How can I check the failing attribute? 

and the full system config, just like the link to my config repo? didn't understant that part
