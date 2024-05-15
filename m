From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Wed, 15 May 2024 08:56:58 +0000
Message-ID: <304812.c2111946047@nixpkgs.nixlore.dev>
In-Reply-To: <304812@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#issuecomment-2111946047
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test works now with the patches from @pacien for version 0.6 by running `nix build -L .#nixosTests.stalwart-mail`

I'm struggling on how to add a test matrix for both versions, also for 0.8. The newer version requires different settings for the test to work :(

Should I create a different test at `nixos/tests/stalwart_0_6.nix` and `nixos/tests/stalwart.nix`?
