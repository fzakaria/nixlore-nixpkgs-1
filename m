From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gopls` can not work in project with go mod `go 1.22`
Date: Mon, 04 Mar 2024 08:38:19 +0000
Message-ID: <293180.c1976014409@nixpkgs.nixlore.dev>
In-Reply-To: <293180@nixpkgs.nixlore.dev>
References: <293180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293180#issuecomment-1976014409
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> after reading your comment again, i think you suggestion is instead of pinning gopls and friends ( eg golangci-lint) you suggesting is to change default and ping everything that is not compatible ?
> 
> is this right ? ( sorry for replying before you )

Yes, that is my suggestion.

> Bumping the default go version is not always that easy and usually generates a bit of fallout

I understand this, but I think this is rather an issue on our side we should fix and not a problem intrinsic to the Go toolchain.
