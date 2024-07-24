From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `error: opening file '/nix/store/....': No such file or directory` on nix store commands
Date: Wed, 24 Jul 2024 19:26:01 +0000
Message-ID: <329604.c2248747117@nixpkgs.nixlore.dev>
In-Reply-To: <329604@nixpkgs.nixlore.dev>
References: <329604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329604#issuecomment-2248747117
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suggest running `sudo nix-store --verify --repair --check-contents` as the repair command (exactly as is).

For help/questions you can get more help on discourse.nixos.org, would probably get more attention than asking here IMO.
