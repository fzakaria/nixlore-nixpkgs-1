From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean4: 4.9.0 -> 4.9.1
Date: Sun, 08 Sep 2024 03:15:35 +0000
Message-ID: <331445.c2336528259@nixpkgs.nixlore.dev>
In-Reply-To: <331445@nixpkgs.nixlore.dev>
References: <331445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331445#issuecomment-2336528259
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's just a time out which can be fixed like: https://github.com/NixOS/nixpkgs/commit/2d1b5aa1fe72ef401a91e2e8408a939be5c1b238

I'm not sure though if ofborg has the same resources as hydra does and if this will time out on hydra.
