From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: disallow setting config in specialArgs of evalModules
Date: Thu, 20 Mar 2025 00:50:35 +0000
Message-ID: <391101.c2738690683@nixpkgs.nixlore.dev>
In-Reply-To: <391101@nixpkgs.nixlore.dev>
References: <391101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391101#issuecomment-2738690683
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave up on this - https://github.com/NixOS/nixpkgs/pull/391017#issuecomment-2734943374

> No, I can't.
> 
> https://github.com/NixOS/nixpkgs/blob/3597d3ddb4b66ae92d74aae6af0da7095e11c379/nixos/lib/eval-cacheable-options.nix#L35-L36

The NixOS module system is relying on setting `config` via `specialArgs` to throw an intentional error, and I don't know enough to refactor it.
