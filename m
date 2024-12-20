From: "implr" <implr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] solana-validator: drop
Date: Fri, 20 Dec 2024 11:21:10 +0000
Message-ID: <366672.c2556806861@nixpkgs.nixlore.dev>
In-Reply-To: <366672@nixpkgs.nixlore.dev>
References: <366672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366672#issuecomment-2556806861
X-GitHub-Login: implr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should edit `pkgs/top-level/aliases.nix` as well

Done

@0xnetfox, @aikooo7, @happysalada (maintainers of solana-cli):
How do you feel about renaming solana-cli to just `solana` later, so it can be an unified package? We'd also need to switch the upstream to agave, as solana-labs/solana is no longer maintained.
