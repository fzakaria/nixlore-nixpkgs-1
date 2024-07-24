From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.10.0 -> 0.10.1
Date: Wed, 24 Jul 2024 13:34:14 +0000
Message-ID: <329637.c2247952665@nixpkgs.nixlore.dev>
In-Reply-To: <329637@nixpkgs.nixlore.dev>
References: <329637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329637#issuecomment-2247952665
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this be targetting `staging` branch?

Usually, we would target `master` for neovim updates.
The number of rebuilds in quite high, but consists in very light derivations (vim plugins).
