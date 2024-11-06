From: "hoh" <hoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: change option `enableTCPIP` to actually mean TCP/IP.
Date: Wed, 06 Nov 2024 10:49:22 +0000
Message-ID: <353707.rc1830809609@nixpkgs.nixlore.dev>
In-Reply-To: <353707.rc1829606860@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev> <353707.rc1829606860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707#discussion_r1830809609
X-GitHub-Login: hoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-listen-addresses.nix b/nixos/tests/postgresql-listen-addresses.nix

Thanks for linking to that PR, I didn't know about it. Do you think it would be relevant to test the behavior of these options with all PG versions ? My understanding is that this is not affected by the different versions.
