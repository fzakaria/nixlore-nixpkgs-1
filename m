From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-conduit: 0.9.0 -> 0.10.3
Date: Fri, 23 May 2025 12:04:29 +0000
Message-ID: <409425.c2904204780@nixpkgs.nixlore.dev>
In-Reply-To: <409425@nixpkgs.nixlore.dev>
References: <409425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409425#issuecomment-2904204780
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, just for documentation purposes.
The most popular rust rocksdb binding lib
https://github.com/rust-rocksdb/rust-rocksdb
has not yet transitioned to v10.x
so stalwart and surrealdb should not run as expected (and any other rust package that depends on rocksdb)
The stalwart update is coming next week, so people will be testing.
I will test surrealdb once the new major version comes out.
