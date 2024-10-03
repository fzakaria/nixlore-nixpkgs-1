From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.nbd: init at 1.20.2
Date: Thu, 03 Oct 2024 16:40:38 +0000
Message-ID: <345908.c2391861743@nixpkgs.nixlore.dev>
In-Reply-To: <345908@nixpkgs.nixlore.dev>
References: <345908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345908#issuecomment-2391861743
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a few instances of this pattern in the repo, e.g.: https://github.com/NixOS/nixpkgs/blob/5190ddc27dc6a083df998f50abb38557932d80b0/pkgs/games/dwarf-fortress/wrapper/default.nix#L144-L148

The condition you wrote is exactly the negation of the other one.
