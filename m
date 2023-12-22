From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.aiohttp-zlib-ng: 0.1.1 -> 0.1.2, python311Packages.cpufeature: init at 0.2.1
Date: Fri, 22 Dec 2023 11:56:18 +0000
Message-ID: <275890.c1867600771@nixpkgs.nixlore.dev>
In-Reply-To: <275890@nixpkgs.nixlore.dev>
References: <275890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275890#issuecomment-1867600771
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to add `cpufeature` to propagatedBuildInputs.
https://github.com/bdraco/aiohttp-zlib-ng/blob/9e381c8ec93051fa85df6f49c62c2106ce16daa9/pyproject.toml#L28
