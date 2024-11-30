From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg-gvm: move from top-level package
Date: Sat, 30 Nov 2024 12:29:11 +0000
Message-ID: <359421.r2470897876@nixpkgs.nixlore.dev>
In-Reply-To: <359421@nixpkgs.nixlore.dev>
References: <359421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359421#pullrequestreview-2470897876
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Code LGTM. However: as long as you used built this against the correct postgresql version it still worked before, correct?

I think this warrants a `pg-gvm = throw "..."` expression in `aliases.nix`.
