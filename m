From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: edgedb
Date: Wed, 02 Oct 2024 00:39:54 +0000
Message-ID: <345806.c2387328461@nixpkgs.nixlore.dev>
In-Reply-To: <345806@nixpkgs.nixlore.dev>
References: <345806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345806#issuecomment-2387328461
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> have you tried specifically this command ? `nix build github:nixos/nixpkgs/8b832758af5773048aae830eb55cb11bb572266c#edgedb`
> 
> also what do you mean, `strange and also edgedb's nix store is same`

1. yes i did
2. I mean nix should be same nixpkgs -> same output but we have different result
3. That command(nix build) and my home-manager switch have same error, result and hash(`/nix/store/5b2z7d8x5iyzcv5kx5sdq8cq7qr7ymrs-edgedb-5.3.0.drv`)
