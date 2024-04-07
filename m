From: "bddvlpr" <bddvlpr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vrc-get: 1.5.2 -> 1.8.0
Date: Sun, 07 Apr 2024 10:25:23 +0000
Message-ID: <302297.c2041409330@nixpkgs.nixlore.dev>
In-Reply-To: <302297@nixpkgs.nixlore.dev>
References: <302297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302297#issuecomment-2041409330
X-GitHub-Login: bddvlpr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I could not found documentation to get the suitable hash of fetchCrate and cargoHash so I ran nix-build -A vrc-get and get new hash from the error message.
Could you let me know what's the best way to get hashes?

If using the new `nix-commands`, [nix hash](https://nixos.org/manual/nix/stable/command-ref/new-cli/nix3-hash), else [nix-hash](https://nixos.org/manual/nix/stable/command-ref/nix-hash.html). 

> If nixpkgs team allows, I want to update nixpkgs in my deployment CD (on github actions) and add to README.
Could you let me know if it is allowed to create pull requests automatically and preferred action / workflow for updating nixpkgs distribution?

Nixpkgs already has a solution for that, [nixpkgs-update](https://ryantm.github.io/nixpkgs-update/).
