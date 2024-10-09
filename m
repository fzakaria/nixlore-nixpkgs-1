From: "trim21" <trim21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go-task: 3.38.0 -> 3.39.2
Date: Wed, 09 Oct 2024 16:46:26 +0000
Message-ID: <347340.c2402821713@nixpkgs.nixlore.dev>
In-Reply-To: <347340@nixpkgs.nixlore.dev>
References: <347340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347340#issuecomment-2402821713
X-GitHub-Login: trim21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Just run go mod update on the package.
> > > >
> > 
> > 
> > do you mean `go mod vendor` ?
> 
> I meant nix-update https://github.com/Mic92/nix-update but probably got distracted while writting

It's actually just `go mod vendor` and `nix hash path ./vendor`
