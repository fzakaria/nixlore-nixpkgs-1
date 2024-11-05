From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/postgresql: change option `enableTCPIP` to actually mean TCP/IP.
Date: Tue, 05 Nov 2024 15:56:05 +0000
Message-ID: <353707.rc1829606860@nixpkgs.nixlore.dev>
In-Reply-To: <353707.patch.aa8d6718df81@nixpkgs.nixlore.dev>
References: <353707@nixpkgs.nixlore.dev> <353707.patch.aa8d6718df81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353707#discussion_r1829606860
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-listen-addresses.nix b/nixos/tests/postgresql-listen-addresses.nix

Depending on what goes in first, we need to either adjust here or #352966, where we move all the postgres tests into `nixos/tests/postgresql` and make sure to run them against all PG versions etc.
