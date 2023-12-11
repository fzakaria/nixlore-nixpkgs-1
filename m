From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: pkgs.nixos
Date: Mon, 11 Dec 2023 00:59:10 +0000
Message-ID: <270294.c1849163798@nixpkgs.nixlore.dev>
In-Reply-To: <270294@nixpkgs.nixlore.dev>
References: <270294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270294#issuecomment-1849163798
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this is a good reason to not have `pkgs.nixos` at all. It's recursive nature (Nixpkgs specifies NixOS specifies Nixpkgs) gives rise to such problems. How about deprecating the function and just delegating people to the actual NixOS entry points?
