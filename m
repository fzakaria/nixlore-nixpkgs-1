From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.timescaledb_toolkit: fix on macos
Date: Sun, 11 Aug 2024 18:16:14 +0000
Message-ID: <332353.c2282844963@nixpkgs.nixlore.dev>
In-Reply-To: <332353@nixpkgs.nixlore.dev>
References: <332353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332353#issuecomment-2282844963
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been investigating an build failure of pgvecto-rs and seems like this commit is the culprit (specifically, setting `RUSTFLAGS` to an empty string breaks the build).
I'll submit a PR to workaround this issue, but just wanted to let you know.

Related: https://github.com/NixOS/nixpkgs/pull/324127#issuecomment-2282753182
