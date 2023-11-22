From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.torchlibrosa: add missing resampy dependency
Date: Wed, 22 Nov 2023 15:09:27 +0000
Message-ID: <268844.c1822951701@nixpkgs.nixlore.dev>
In-Reply-To: <268844@nixpkgs.nixlore.dev>
References: <268844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268844#issuecomment-1822951701
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure torchlibrosa really needs resampy.
There are no explicit dependencies, so I think users should add resampy to their own environment.
