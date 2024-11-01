From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ente-auth: fix build failure because of wrong icon path
Date: Fri, 01 Nov 2024 12:51:33 +0000
Message-ID: <352749.c2451823308@nixpkgs.nixlore.dev>
In-Reply-To: <352749@nixpkgs.nixlore.dev>
References: <352749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352749#issuecomment-2451823308
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for your contribution!
> > @MrSom3body can you share more details about what are you trying to fix? This package builds for me on master, but I get this error with your change:
> > ```
> > install: cannot stat '/nix/store/dxgqlaxsjydgxshh29f0qsz7jszlkdgs-ente-auth-4.0.2/app/ente-auth/data/flutter_assets/assets/icons/auth-icon.png': No such file or directory
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > To test the build yourself, you can run `nix-build -A ente-auth` from the root of your fork of nixpkgs.
> 
> Huh, that's weird, I get the same error message if I do not have the change. Here's my [log](https://gist.github.com/MrSom3body/76f799b736df35d285149d048192823b).
> 
> Going into the directory that it build, I can see the following directory structure:

Are you also using Lix, like the original reporter of the build failure?
