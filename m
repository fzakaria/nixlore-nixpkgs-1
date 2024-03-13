From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bitcoind` doesn't have wallet methods enabled
Date: Wed, 13 Mar 2024 19:38:38 +0000
Message-ID: <295444.c1995527491@nixpkgs.nixlore.dev>
In-Reply-To: <295444@nixpkgs.nixlore.dev>
References: <295444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/295444#issuecomment-1995527491
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `bitcoin-cli` doesn't have wallet methods enabled.

Are you using `bitcoind` from nixpkgs? Because `bitcoin-cli` is just a stupid RPC and `Method not found` comes from `bitcoind` not `bitcoin-cli` IIRC.
