From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: init build-image subcommand
Date: Fri, 22 Nov 2024 12:46:23 +0000
Message-ID: <347275.c2493682105@nixpkgs.nixlore.dev>
In-Reply-To: <347275@nixpkgs.nixlore.dev>
References: <347275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347275#issuecomment-2493682105
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated

- the list of variants in the description
- the list of changed file names in the description
- the nix-diff outputs for built images (for those that are both in master and this branch): https://gist.github.com/phaer/f2fe4d863f831141b80938a1f6c702df

The only things missing (besides testing & reviews) are
- changelog entry & manual update on image building
- integrating repart-built images
- possibly a port of the nixos-generate cli for backwards compat, even though `nixos-rebuild build-image` should already have all(?) of it's features.

Of those, only the changelog & manual are needed for a merge IMO. I thought this will be to late for 24.11 so I targeted 25.05 (in mRenamedOptionModule and so).
I can wait for 24.11 and rebase on master after that, when 25.05 release notes are started?
Happy to work on the manual soon, but It can't hurt to get eventual feedback on the technical design first ;)
