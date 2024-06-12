From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Wed, 12 Jun 2024 10:50:05 +0000
Message-ID: <319153.c2162699017@nixpkgs.nixlore.dev>
In-Reply-To: <319153@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#issuecomment-2162699017
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What systems are these? It looks to me from lib/systems/default.nix that every system should have that set.

https://github.com/nix-community/crate2nix/blob/cf034861fdc4e091fc7c5f01d6c022dc46686cf1/sample_projects/empty_cross/default.nix#L11

Also https://github.com/NixOS/nixpkgs/pull/278679

I tried fixing this in https://github.com/NixOS/nixpkgs/pull/318795 but I didn't test all the systems.
