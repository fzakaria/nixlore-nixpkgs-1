From: "mo8it" <mo8it@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: rustlings
Date: Fri, 30 Aug 2024 07:21:34 +0000
Message-ID: <334595.c2320318372@nixpkgs.nixlore.dev>
In-Reply-To: <334595@nixpkgs.nixlore.dev>
References: <334595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334595#issuecomment-2320318372
X-GitHub-Login: mo8it
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Interesting package request. But does it make sense given that you need to modify the rustling files in order to use it? I personally used the flake.nix that's included in the project. which I think are removed in the new release :(
> 
> Take a look at [this issue](https://github.com/rust-lang/rustlings/issues/2054). The maintainer of rustlings explained why the flake.nix was removed.

TL;DR: All required files are embedded in the binary now. The exercises are dumped on initialization.

I am the new author. If you need any help, don't hesitate to ping me.

Note that a new version was published yesterday.
