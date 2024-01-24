From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialize: 0.17.0 -> 0.84.0
Date: Wed, 24 Jan 2024 12:24:43 +0000
Message-ID: <282699.c1908025287@nixpkgs.nixlore.dev>
In-Reply-To: <282699@nixpkgs.nixlore.dev>
References: <282699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282699#issuecomment-1908025287
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petrosagg thank you for the diff!
the problem with rocksdb linking indeed happens during the check phase, so we can skip that for now, for sure.

I just have a question regarding the cargoBuildFlags, why only build environmentd and clusterd, are those the only two binaries needed to run materialized ? I'm don't know that actually since I was just about to test.
