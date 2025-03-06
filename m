From: "xdinterface" <xdinterface@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: angular-language-server: collision with typescript
Date: Thu, 06 Mar 2025 21:47:21 +0000
Message-ID: <387400.c2705015694@nixpkgs.nixlore.dev>
In-Reply-To: <387400@nixpkgs.nixlore.dev>
References: <387400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387400#issuecomment-2705015694
X-GitHub-Login: xdinterface
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Typescript isn't the kind of thing that goes in your system packages. Look into https://nix.dev/tutorials/first-steps/declarative-shell per project.
> > 
> > 
> > Nix packages should generally not have the license present at root.
> 
> While that is true, again, typescript doesn't go in one's config. That would avoid this becoming a blocking issue in the first place.

I see your point about nix-shells being good practice, but I still think properly packaged Nix modules shouldn't collide regardless of how they're installed.
