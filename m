From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages: replace custom installPhase with buildPostgresqlExtension helper
Date: Mon, 30 Sep 2024 14:48:04 +0000
Message-ID: <344039.r2337792124@nixpkgs.nixlore.dev>
In-Reply-To: <344039@nixpkgs.nixlore.dev>
References: <344039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344039#pullrequestreview-2337792124
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with the current state since it makes the situation easier for extension packages, but I don't really like it.

But I wonder, how much effort would it be to patch PGXS to not assume the output of `pg_config` as base installation directory?
