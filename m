From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart-mail: 0.6.0 -> 0.8.0; rocksdb_8_11: init at 8.11.4
Date: Sun, 21 Apr 2024 21:53:29 +0000
Message-ID: <304812.c2068213878@nixpkgs.nixlore.dev>
In-Reply-To: <304812@nixpkgs.nixlore.dev>
References: <304812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304812#issuecomment-2068213878
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rocksdb update is a hard one. There is lots of stuff depending on it, especiaply in rust land. We have to wait for enough libraries to have an updated version of rocksdb before we can update.

The stalwart update will break the module. Someone is preparing an updated module and will do the upgrade at the same time.
