From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Sat, 06 Jul 2024 07:26:55 +0000
Message-ID: <322573.c2211692289@nixpkgs.nixlore.dev>
In-Reply-To: <322573@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#issuecomment-2211692289
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@seanrmurphy good find!! i just committed the changes you made and applied them to my local machine, i'm also on x86_64 nixos and don't really know how best to test for the other common architectures.

@kirillrdy @wegank tagging you in case you have opinions on our attempts at making wrangler a standalone package. part of the complexity is that this package is part of a monorepo, which pnpm fetchDeps don't directly support, and has other complex binaries like workerd to bundle in.

it would help if someone particularly knowledgeable about pnpm in nix could review, there's a ton of hard links to files using relative locations and i'm not sure how to best make this work while not wasting a ton of space.
