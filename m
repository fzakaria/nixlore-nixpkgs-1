From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Sat, 04 May 2024 14:15:22 +0000
Message-ID: <304812.c2094217569@nixpkgs.nixlore.dev>
In-Reply-To: <304812@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#issuecomment-2094217569
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since Stalwart requires a specific RocksDB version, I think it would be a good idea to add a new derivation, stalwart-rockdb, and keep it pinned to the version needed by Stalwart. We are already doing something similar with JDK to support JetBrains editors, with a derivation called jetbrains-jdk:
https://search.nixos.org/packages?channel=unstable&from=0&size=50&sort=relevance&type=packages&query=jetbrains-jdk
