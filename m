From: "vacy" <vacy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: valkey
Date: Tue, 12 May 2026 08:21:07 +0000
Message-ID: <387010.c4428639414@nixpkgs.nixlore.dev>
In-Reply-To: <387010@nixpkgs.nixlore.dev>
References: <387010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387010#issuecomment-4428639414
X-GitHub-Login: vacy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Still fails for 25.11: [hydra.nixos.org/build/328828827](https://hydra.nixos.org/build/328828827).
> 
> After trying a few times I was able to build the package, so now I think it's just flaky.
> 

My system tried the whole night and didn't manage to pass the test. 
I did not work on the doCheck = false that doridian provided.
