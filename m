From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ruff: 0.1.7 -> 0.1.8, ruff-lsp: 0.0.45 -> 0.0.47
Date: Wed, 13 Dec 2023 23:35:33 +0000
Message-ID: <274092.r1780658573@nixpkgs.nixlore.dev>
In-Reply-To: <274092@nixpkgs.nixlore.dev>
References: <274092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274092#pullrequestreview-1780658573
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I took a look at potential breakages because people lint their scripts with ruff and I would suggest to remove the following:
- https://github.com/NixOS/nixpkgs/blob/cfb8505a8fefe7a57f392f85ce9d9dbe9066a6ef/pkgs/development/python-modules/diffusers/default.nix#L102
- https://github.com/NixOS/nixpkgs/blob/cfb8505a8fefe7a57f392f85ce9d9dbe9066a6ef/pkgs/development/python-modules/weasel/default.nix (not sure why black or pre-commit are there either) #274096

and maybe remove those:
- https://github.com/NixOS/nixpkgs/blob/cfb8505a8fefe7a57f392f85ce9d9dbe9066a6ef/nixos/modules/image/repart.nix#L172-L174
