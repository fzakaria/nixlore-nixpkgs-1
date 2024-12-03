From: "MikaelElkiaer" <MikaelElkiaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet-{sdk,runtime,aspnetcore}_{6,7}: mark as EOL
Date: Tue, 03 Dec 2024 13:33:46 +0000
Message-ID: <358533.c2514571783@nixpkgs.nixlore.dev>
In-Reply-To: <358533@nixpkgs.nixlore.dev>
References: <358533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358533#issuecomment-2514571783
X-GitHub-Login: MikaelElkiaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But I am met with error: Package ‘dotnet-core-combined’ in /nix/store/ab78nf3ad8ly49zfyd3igw3f2n5q7fz4-source/pkgs/development/compilers/dotnet/build-dotnet.nix:212 is marked as insecure, refusing to evaluate..
> > So far I've had to either:
> 
> You shouldn't be seeing this after removing all references to 6/7. Maybe I don't understand exactly what you're doing. Could you share the command used to reproduce it?

A simple `home-manager build` or `home-manager switch` will do this.
My entire config can be seen here: https://github.com/MikaelElkiaer/dotfiles/blob/main/home/nixos/.config/home-manager/home.nix (note that this currently works as I have added the `nixpkgs.config.permittedInsecurePackages`).
