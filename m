From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-direnv: respect configured nix package
Date: Wed, 20 Dec 2023 09:00:51 +0000
Message-ID: <275591.c1864098457@nixpkgs.nixlore.dev>
In-Reply-To: <275591@nixpkgs.nixlore.dev>
References: <275591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275591#issuecomment-1864098457
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should we not instead make this the default of the `nix-direnv.package` option, so that it can still be overridden if needed?

That's a good point, though then you need to remember to override `nix` if you for example take `nix-direnv` from unstable. But if https://github.com/nix-community/nix-direnv/issues/451 is resolved and we prefer to pick up `nix` from `PATH`, then this is not a big issue I suppose.
