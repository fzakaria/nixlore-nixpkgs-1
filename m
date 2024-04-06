From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] teto/haskell tools nvim enable tests
Date: Sat, 06 Apr 2024 18:15:00 +0000
Message-ID: <302147.c2041157118@nixpkgs.nixlore.dev>
In-Reply-To: <302147@nixpkgs.nixlore.dev>
References: <302147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302147#issuecomment-2041157118
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

great.  luarocks-nix should already  add test_dependencies to `checkInputs ` though on the nix side it may need some adjustements. If you do the change in a haskell-tools-nvim, I can try it out and make the required changes in nixpkgs

Anyway waiting for https://github.com/NixOS/nixpkgs/pull/294057#issuecomment-2041146689 to get merged before merging this
