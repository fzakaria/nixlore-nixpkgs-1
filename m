From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Assorted haskellPackages fixes
Date: Wed, 12 Jun 2024 18:05:23 +0000
Message-ID: <317451.c2163626049@nixpkgs.nixlore.dev>
In-Reply-To: <317451@nixpkgs.nixlore.dev>
References: <317451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317451#issuecomment-2163626049
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, well. Please follow the general rules for creating backports. (i.e. use the right cherry-pick command)
When you edit the hackage-packages.nix make sure to also remove the hydraPlatforms = none line.
