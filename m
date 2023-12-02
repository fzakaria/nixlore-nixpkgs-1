From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update
Date: Sat, 02 Dec 2023 20:16:13 +0000
Message-ID: <271429.c1837244094@nixpkgs.nixlore.dev>
In-Reply-To: <271429@nixpkgs.nixlore.dev>
References: <271429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271429#issuecomment-1837244094
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add them to https://github.com/nixos/nixpkgs/blob/master/pkgs/development/node-packages/overrides.nix
> 
> but if you need an update for anything in this, it should be moved out of nodePackages. see #229475

I don't understand how to add these to the `overrides.nix` :thinking:

Adding it using `buildNpmPackage` is turning out to be quite the pain since they are using pnpm and referencing other local packages. I might take another stab at it but for now I will just reference this branch.
