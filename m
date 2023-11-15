From: "ktaf" <ktaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.1.7 -> 0.1.9
Date: Wed, 15 Nov 2023 07:00:46 +0000
Message-ID: <267486.c1811906137@nixpkgs.nixlore.dev>
In-Reply-To: <267486@nixpkgs.nixlore.dev>
References: <267486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267486#issuecomment-1811906137
X-GitHub-Login: ktaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > ```
> > > go: downloading github.com/go-playground/locales v0.14.1
> > > go: downloading golang.org/x/arch v0.3.0
> > > go: downloading github.com/chenzhuoyu/base64x v0.0.0-20221115062448-fe3a3abad311
> > > go: downloading github.com/klauspost/cpuid/v2 v2.2.4
> > > go: downloading github.com/twitchyliquid64/golang-asm v0.15.1
> > > installing
> > > error: hash mismatch in fixed-output derivation '/nix/store/5rzszc1llc1a8xlsqmlyrcdi9vlg6y5d-ollama-0.1.9-go-modules.drv':
> > >          specified: sha256-Qt5QVqRkwK61BJPVhFWtox6b9E8BpAIseNB0yhh+/90=
> > >             got:    sha256-NrRj+YmsNgehxgPL/fzG4sH1CCt42KMkhpNyifiyDWM=
> > > error: 1 dependencies of derivation '/nix/store/jsbfy28bng85ljqcfia9kc04h297gq1p-ollama-0.1.9.drv' failed to build
> > > ```
> > > 
> > > 
> > >     
> > >       
> > >     
> > > 
> > >       
> > >     
> > > 
> > >     
> > >   
> > > Please update the modules hash.
> > 
> > 
> > Done.
> 
> I see your fix also added a merge commit. You should probably rebase against master instead.

Rebased!
