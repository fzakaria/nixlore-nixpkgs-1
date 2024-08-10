From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.highspy: init at 1.7.2
Date: Sat, 10 Aug 2024 03:51:48 +0000
Message-ID: <333276.c2278965852@nixpkgs.nixlore.dev>
In-Reply-To: <333276@nixpkgs.nixlore.dev>
References: <333276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333276#issuecomment-2278965852
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe I need to use same src (like inherit (highs) src;)?

That's a good idea. We could add an argument like `enablePython` to `highs`, but it's easier to add a new package that shares `src`.
