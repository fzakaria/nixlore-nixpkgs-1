From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule: checkPhase is very slow
Date: Fri, 02 Feb 2024 02:23:53 +0000
Message-ID: <285362.c1922673936@nixpkgs.nixlore.dev>
In-Reply-To: <285362@nixpkgs.nixlore.dev>
References: <285362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285362#issuecomment-1922673936
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `go build` and `go test` do accept multiple dirs so we could technically just do `buildGoDir test $(getGoDirs test)` assuming we've modified buildGoDir to accept multiple directories and pass them as arguments to `go $cmd`

Could we not make the argument list too big for large projects this way?
