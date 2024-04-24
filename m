From: "networkException" <networkException@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/vaultwarden: drop outdated ownership requirements for environmentFile
Date: Wed, 24 Apr 2024 22:59:43 +0000
Message-ID: <304825.c2075999809@nixpkgs.nixlore.dev>
In-Reply-To: <304825@nixpkgs.nixlore.dev>
References: <304825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304825#issuecomment-2075999809
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I get that its no problem for you to understand the intention of my changes with all the context a frequent nixpkgs contributor has.

I believe looking at a change alone can be daunting for someone not familiar with systemd or the issue with having secrets in the /nix/store (and why things end up there) however, as such I try to state intention for changes explicitly.

Perhaps next time thats something for you to consider as well, given that there's no harm in a somewhat longer commit message :)
