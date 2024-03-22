From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-pgrx: refactor
Date: Fri, 22 Mar 2024 11:26:37 +0000
Message-ID: <296336.r1954562110@nixpkgs.nixlore.dev>
In-Reply-To: <296336@nixpkgs.nixlore.dev>
References: <296336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296336#pullrequestreview-1954562110
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks awesome, thank you!

I've build both affected extensions and they seem to build fine on x86_64-linux.
`pgvecto-rs` did not rebuild since nothing changed, but `timescaledb_toolkit` seems to have been rebuilt because `cargoHash` of pgrx 0_10_2 changed, not really sure why.

Reviewed-by: diogotcorreia <diogotcorreia@users.noreply.github.com>
