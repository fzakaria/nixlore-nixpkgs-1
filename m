From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: fix build failure because of wrong icon path
Date: Fri, 01 Nov 2024 13:55:53 +0000
Message-ID: <352749.c2451914292@nixpkgs.nixlore.dev>
In-Reply-To: <352749@nixpkgs.nixlore.dev>
References: <352749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352749#issuecomment-2451914292
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > install: cannot stat '/nix/store/q0ckhxy060rb82714z391xl0gfisqrsp-ente-auth-4.0.2/app/data/flutter_assets/assets/icons/auth-icon.png': No such file or directory
> > > 
> > > 
> > > I get this error also with `nix` on both `nixos-unstable-small` and `master`. Tested with:
> > > ```
> > > * nix-2.18.8
> > > 
> > > * nix-2.24.9
> > > 
> > > * lix-2.90.0
> > > 
> > > * lix-2.91.1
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
> > > (I am also a `lix` user but tested and build in `nix-shell -p nixVersions.nix_2_18` etc)
> > 
> > 
> > Spawning a shell is insufficient. The Nix daemon is unaffected by this.
> 
> Sorry, didn't think. I tested an fedora, my daemon is from `nix-2.21.2` 🤷‍♂️

Yeah can confirm for 2.18 now (back at my NixOS machine). And nice find. I just wonder why @chewblacka said the build worked for them without this fix.
