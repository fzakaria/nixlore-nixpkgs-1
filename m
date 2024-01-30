From: "minikN" <minikN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot load `amdgpu` after updating flake
Date: Tue, 30 Jan 2024 22:00:34 +0000
Message-ID: <285092.c1917967430@nixpkgs.nixlore.dev>
In-Reply-To: <285092@nixpkgs.nixlore.dev>
References: <285092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/285092#issuecomment-1917967430
X-GitHub-Login: minikN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @minikN Sorry! ad-blocker was too aggressive :)
> 
> Yeah, that's definitely the same issue.
> 
> > Not sure why it needs to be present in nixos-unstable if I have nixpkgs-unstable as an input and it's present there.
> 
> I'm not sure what you mean by this. Your system seems to be using nixos-unstable. I don't see a reference to nixpkgs-unstable in there.

Sorry, just realized that I'm indeed using `nixos-unstable`. I just read up on it on the wiki:

> For [Nix](https://nixos.wiki/wiki/Nix) users, nixpkgs-unstable is the bleeding-edge, where packages pass only basic build tests and are upgraded continuously.
For [NixOS](https://nixos.wiki/wiki/NixOS) users, nixos-unstable is the bleeding-edge, where packages pass build tests and integration tests on a VM, and are tested from the perspective of being an operative system (this means things like the X server, KDE, various servers, and lower level details like installing bootloaders and runnning the nixos installation steps are also tested).

This means because I'm running NixOS and not just nix, I need to wait until that PR get's to `nixos-unstable`, is that correct?
