From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add option in nix-ld module to load all libraries installed in the system
Date: Thu, 27 Nov 2025 04:13:23 +0000
Message-ID: <354513.c3584128258@nixpkgs.nixlore.dev>
In-Reply-To: <354513@nixpkgs.nixlore.dev>
References: <354513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354513#issuecomment-3584128258
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I use libraries from `steam-run`, which covers all my needs.
> > ```
> > libraries = [(pkgs.runCommand "steamrun-lib" {}
> >   "mkdir $out; ln -s ${inputs.pkgs.steam-run.fhsenv}/usr/lib64 $out/lib")];
> > ```
> 
> ya happen to know if it's possible to make that work with games in lutris ? Launching the executable through the terminal works thanks to this but doesn't when using lutris

Sorry I do not use lutris. But I sometimes use binfmt to launch windows exe and it just works. I do not know if it is helpful for your games.
```
boot.binfmt.emulatedSystems = [ "x86_64-windows" ];
```
