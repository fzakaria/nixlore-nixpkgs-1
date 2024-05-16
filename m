From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Thu, 16 May 2024 15:32:11 +0000
Message-ID: <304812.c2115561528@nixpkgs.nixlore.dev>
In-Reply-To: <304812@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#issuecomment-2115561528
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the nixos module currently defaults to the `0.6` version, the nixos test also uses `0.6`.
I think that test should either use the latest version or there should be tests for both versions.

Edit: Saw that in another message that a `0.8` is planned to be in a different PR, which is fine with me.
