From: "mertalev" <mertalev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] postgresqlPackages.vectorchord: init at 0.4.2
Date: Mon, 19 May 2025 22:12:53 +0000
Message-ID: <392710.c2892406314@nixpkgs.nixlore.dev>
In-Reply-To: <392710@nixpkgs.nixlore.dev>
References: <392710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392710#issuecomment-2892406314
X-GitHub-Login: mertalev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Immich dev here! Just a heads up that we plan to switch to VectorChord in a release this week, with 0.3.0 as the minimum supported version. We'll remove pgvecto.rs support later in the coming months, so it's recommended to switch when possible. That being said, pgvecto.rs will still work for now without any manual intervention, so it's okay if you can't make the switch right away.
