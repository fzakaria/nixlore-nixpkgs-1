From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.pgvecto-rs: init at 0.2.1
Date: Mon, 04 Mar 2024 17:24:54 +0000
Message-ID: <287632.c1977098951@nixpkgs.nixlore.dev>
In-Reply-To: <287632@nixpkgs.nixlore.dev>
References: <287632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287632#issuecomment-1977098951
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pgvecto.rs v0.2.1 [was released today](https://github.com/tensorchord/pgvecto.rs/discussions/405), I updated this PR to reflect that.
Unfortunately this does not use pgrx >= 0.11.3 yet, so aarch64 is still not part of the platform list.
