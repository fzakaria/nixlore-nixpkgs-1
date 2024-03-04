From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `gopls` can not work in project with go mod `go 1.22`
Date: Mon, 04 Mar 2024 08:13:52 +0000
Message-ID: <293180.c1975960367@nixpkgs.nixlore.dev>
In-Reply-To: <293180@nixpkgs.nixlore.dev>
References: <293180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293180#issuecomment-1975960367
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still don't think this is the right approach. Packages that currently don't work with Go 1.22.0 won't work with 1.22.1 either. Upstream must implement the support for the next minor version, so the constraint in toolchain is closely related to the package itself. That's why the package that depends on an older version of Go should explicitly pin that toolchain so that we can just use the latest Go release by default.

I am a bit confused by this comment.  

> I still don't think this is the right approach

i said, its simplest

> Packages that currently don't work with Go 1.22.0 won't work with 1.22.1 either

gopls ( package in question ) works with 1.22.0, should also work with  1.22.1

> That's why the package that depends on an older version of Go should explicitly pin that toolchain

nixpkgs pins go for any package that is not compatible with default version


I think, most likely there is just some miscommunication going on, so please treat my comments as such
