From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] postgresql_17: init at 17.0
Date: Sat, 26 Oct 2024 12:26:28 +0000
Message-ID: <351253.c2439559907@nixpkgs.nixlore.dev>
In-Reply-To: <351253@nixpkgs.nixlore.dev>
References: <351253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351253#issuecomment-2439559907
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re jit/llvm + lantern, see above: This already fails for 12-16, and also before this update. So unrelated.

re timescaledb_toolkit: pg17 is not supported upstream, yet: https://github.com/timescale/timescaledb-toolkit/pull/820

re pgvecto-rs: pg17 is not supported upstream, yet: https://github.com/tensorchord/pgvecto.rs/issues/607
