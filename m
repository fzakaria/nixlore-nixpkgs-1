From: "bodby" <bodby@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shantell-sans: init at 1.011
Date: Wed, 13 Nov 2024 09:31:31 +0000
Message-ID: <355623.c2472976823@nixpkgs.nixlore.dev>
In-Reply-To: <355623@nixpkgs.nixlore.dev>
References: <355623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355623#issuecomment-2472976823
X-GitHub-Login: bodby
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A shantell-sans` returns "attribute `shantell-sans` in selection path `shantell-sans` not found". I can `nix-build -A` on other packages in the same directory, though (pkgs/data/fonts/).

I think it's not using my current working directory and instead using my system's nixpkgs. I tried changing NIX_PATH and using `-I .` but neither one works.
