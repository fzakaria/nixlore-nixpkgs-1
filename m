From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] miniupnpc: 2.3.2 -> 2.3.3
Date: Tue, 03 Jun 2025 15:00:38 +0000
Message-ID: <413619.c2935791185@nixpkgs.nixlore.dev>
In-Reply-To: <413619@nixpkgs.nixlore.dev>
References: <413619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413619#issuecomment-2935791185
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build -L -f . nixosTests.upnp.nftables`

this nixos test has been broken for a while it seems, not introduced in this pr.

upstream issue `https://github.com/miniupnp/miniupnp/issues/824`
