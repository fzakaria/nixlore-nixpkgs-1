From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zen-browser: init at 1.0.1-a.22
Date: Sat, 26 Oct 2024 21:27:47 +0000
Message-ID: <347222.c2439741405@nixpkgs.nixlore.dev>
In-Reply-To: <347222@nixpkgs.nixlore.dev>
References: <347222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2439741405
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > @simon-bueler Can you try cloning the repo and doing `nix-build -A zen-browser`?
> > > 
> > > 
> > > Tried that, same error:
> > > ```shell
> > > error: builder for '/nix/store/8zy41lcvragvh9s7qkpbqci2cw71gark-zen-browser-unwrapped-1.0.1-a.12.drv' failed to produce output path for output 'out' at '/nix/store/8zy41lcvragvh9s7qkpbqci2cw71gark-zen-browser-unwrapped-1.0.1-a.12.drv.chroot/root/nix/store/4lhqyiq8h3inl7dcwjijxwnr7qspgs67-zen-browser-unwrapped-1.0.1-a.12'
> > > error: 1 dependencies of derivation '/nix/store/32diyq9dwhhp85sz01hjph55n8kd447w-zen-browser-1.0.1-a.12.drv' failed to build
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
> > > Further up I found:
> > > ```shell
> > > 00:04:17 error: could not compile `style` (lib)
> > > 00:04:17 Caused by:
> > > 00:04:17   process didn't exit successfully: `/nix/store/n4nnqpcaxk621i8lwr86116fv5kfy3jl-rustc-wrapper-1.80.1/bin/rustc ```
> > > ```
> > 
> > 
> > Probably is being caused by the same issue as me. Try building it without anything else open
> 
> Tried it without anything open. But I got a Ryzen 9 3900x and 32GB Ram, could that be still not enough?

Well, that is strange.
