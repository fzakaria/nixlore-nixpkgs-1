From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-conduit: 0.9.0 -> 0.10.3
Date: Thu, 22 May 2025 13:58:44 +0000
Message-ID: <409425.c2901336408@nixpkgs.nixlore.dev>
In-Reply-To: <409425@nixpkgs.nixlore.dev>
References: <409425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409425#issuecomment-2901336408
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The rocksdb update cant be made at this moment.
The latest version of the rust lib for rocksdb doesnt support 10.x
(I checked a week ago, let me know if that has changed since then).

I was planning on waiting for a package to actually use rocksdb 10 before updating.

Im on mobile so its hard for me to check, but can you confirm matrix conduit relies on rocksdb 10.x ?
