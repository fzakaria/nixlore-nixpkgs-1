From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-index: Add mainProgram
Date: Sun, 01 Sep 2024 00:28:51 +0000
Message-ID: <338694.c2323087039@nixpkgs.nixlore.dev>
In-Reply-To: <338694@nixpkgs.nixlore.dev>
References: <338694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338694#issuecomment-2323087039
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I definitely don't agree with this PR, nix-locate is really the "main program" of this package, and as mentioned, you'd need `nix-index` to generate the DB (or use `nix-index-database` for a pregenerated DB).
I'd rather say we don't set it at all for this package.
