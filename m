From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.xformers: 0.03 -> 0.0.22.post7
Date: Wed, 22 Nov 2023 00:58:24 +0000
Message-ID: <269065.r1743389387@nixpkgs.nixlore.dev>
In-Reply-To: <269065@nixpkgs.nixlore.dev>
References: <269065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269065#pullrequestreview-1743389387
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can remove `pyre-extensions` from propagatedBuildInputs and `pythonRelaxDepsHook`.
https://github.com/facebookresearch/xformers/blob/v0.0.22.post7/requirements.txt
