From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.jupyter-server: 2.7.3 -> 2.10.1
Date: Thu, 23 Nov 2023 02:52:07 +0000
Message-ID: <262699.c1823762659@nixpkgs.nixlore.dev>
In-Reply-To: <262699@nixpkgs.nixlore.dev>
References: <262699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262699#issuecomment-1823762659
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should be able to merge now. It took a while because I had to update some dependencies, but it should work.
Since it is close to release, we have to check more than usual to make sure we do not introduce new regressions.

Many false positives are caused by many packages being left broken and the `sandbox = true` setting I have on darwin.
