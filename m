From: "jkachmar" <jkachmar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: torch-2.2.0-rc8
Date: Thu, 02 May 2024 18:35:57 +0000
Message-ID: <283343.c2091243596@nixpkgs.nixlore.dev>
In-Reply-To: <283343@nixpkgs.nixlore.dev>
References: <283343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283343#issuecomment-2091243596
X-GitHub-Login: jkachmar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kashw2 this is no longer an issue strictly as-listed, but fwiw if you check the blame for this code you can see that the workaround was to disable NNPACK[^1].

this isn't a problem for me, but i imagine it might be for others.

[^1]: https://github.com/NixOS/nixpkgs/blame/055ed44f4018d96aa14bffb56410b85069fa9315/pkgs/development/python-modules/torch/default.nix#L254-L256
