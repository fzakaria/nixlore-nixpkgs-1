From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option request: LACT systemd service
Date: Wed, 05 Jun 2024 21:52:40 +0000
Message-ID: <317544.c2151021636@nixpkgs.nixlore.dev>
In-Reply-To: <317544@nixpkgs.nixlore.dev>
References: <317544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317544#issuecomment-2151021636
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note someone did this in their own config: https://github.com/paschoal/dotfiles/blob/5728450b8d4390776b4d6f0506fc980f95e67c7c/hardware/radeon/default.nix

Note, if upstream package includes a unit, it would be better to just include the package in the right systemd option instead.
