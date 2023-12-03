From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: finalAttrs.doCheck -> finalAttrs.finalPackage.doCheck
Date: Sun, 03 Dec 2023 17:07:55 +0000
Message-ID: <271241.c1837540932@nixpkgs.nixlore.dev>
In-Reply-To: <271241@nixpkgs.nixlore.dev>
References: <271241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271241#issuecomment-1837540932
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Either the cross logic needs to take place during the `finalAttrs` fixed-point, or we do [this](https://github.com/NixOS/nixpkgs/blob/5de0b32be6e85dc1a9404c75131316e4ffbc634c/pkgs/games/easyrpg-player/default.nix#L123) everywhere.
