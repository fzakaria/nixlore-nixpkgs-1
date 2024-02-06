From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: checkPhase is very slow
Date: Tue, 06 Feb 2024 00:48:24 +0000
Message-ID: <285362.c1928576190@nixpkgs.nixlore.dev>
In-Reply-To: <285362@nixpkgs.nixlore.dev>
References: <285362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285362#issuecomment-1928576190
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `go build` and `go test` do accept multiple dirs so we could technically just do `buildGoDir test $(getGoDirs test)` assuming we've modified buildGoDir to accept multiple directories and pass them as arguments to `go $cmd`
> 
> Could we not make the argument list too big for large projects this way?

That's possible but I wonder how probable that is. @katexochen if you get a chance, can you try your PR to build Kubernetes or some other large project?
