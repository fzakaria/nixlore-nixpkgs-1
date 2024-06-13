From: "thamenato" <thamenato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: PANTSBUILD
Date: Thu, 13 Jun 2024 20:20:26 +0000
Message-ID: <294330.c2166695411@nixpkgs.nixlore.dev>
In-Reply-To: <294330@nixpkgs.nixlore.dev>
References: <294330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294330#issuecomment-2166695411
X-GitHub-Login: thamenato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a stab at this a couple months ago coming from 0 previous knowledge in how to package things with nix so I might have missed something - the TL;DR is that I was able to create a package that clone the pantsbuild repo and build it by running the pants script that comes with it BUT when I tried running `pants` it gave me an error saying that `pants` does not support running it "directly" anymore and that I should be using `scie-pants`. 

I wonder what else needs to be added to it to allow you to run a compiled version of `pants` OR how to package `scie-pants` (https://github.com/pantsbuild/scie-pants) which will create an isolated python environment and on NixOS it doesn't allow me to run these "unknown binaries" :disappointed:
