From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: suffix PATH rather than prefix
Date: Wed, 01 Jan 2025 23:29:02 +0000
Message-ID: <370022.c2567181358@nixpkgs.nixlore.dev>
In-Reply-To: <370022@nixpkgs.nixlore.dev>
References: <370022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370022#issuecomment-2567181358
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > it's sneaky if the nix version changes without the user knowing and there might be subtle differences between versions
> 
> Yes of course but I think that's an argument _for_ doing this. Ideally, any nix-dependent process should use the same Nix as the nix-daemon which is the one in the environment.

Some people might still have nix 2.3 installed for whatever reason and that will not be compatible with nixpkgs-review.
