From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Wed, 25 Jun 2025 06:55:44 +0000
Message-ID: <392710.c3003592016@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-3003592016
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please rename the first commit to `postgresqlPackages.{pgvectorscale,pgx_ulid}: ...`. This would allow ofborg to actually build it (not a rebuild, but anyway).
