From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] canaille: init at 0.0.56, add module
Date: Thu, 19 Dec 2024 22:44:14 +0000
Message-ID: <333225.c2555901465@nixpkgs.nixlore.dev>
In-Reply-To: <333225@nixpkgs.nixlore.dev>
References: <333225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333225#issuecomment-2555901465
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there.

Just as a curiosity to @funelie, how does these sponsorships get awarded? This PR's nix package is primarily based on my work in another repository https://github.com/soupglasses/phenix/blob/main/nixos/packages/servers/canaille/default.nix

While the NixOS test and NixOS module are new, and its great to get canaille upstream, it feels a bit disappointing that someone gets the NLNet money for a package I created based on copyright infringement (MIT requires the copyright notice to be included in substantial copies of the code). This can also be further seen in the way dependencies are fetched, to the code being character by character the same.

Example 1:
https://github.com/soupglasses/phenix/blob/14dd7b40b3194214d312c8b3d9a89ff3a3230f91/nixos/packages/servers/canaille/default.nix#L73-L79

https://github.com/erictapen/nixpkgs/blob/86f19b7908fba61b49f4c8947882ac4fa2f7b813/pkgs/by-name/ca/canaille/package.nix#L69-L74

Example 2:
https://github.com/soupglasses/phenix/blob/14dd7b40b3194214d312c8b3d9a89ff3a3230f91/nixos/packages/servers/canaille/default.nix#L81-L84

https://github.com/erictapen/nixpkgs/blob/86f19b7908fba61b49f4c8947882ac4fa2f7b813/pkgs/by-name/ca/canaille/package.nix#L64-L67
