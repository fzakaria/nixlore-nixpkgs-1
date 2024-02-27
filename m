From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 0.9.2 -> 0.10.0, python3Packages.sqlglot:20.9.0 -> 21.1, duckdb-engine: 0.9.2 -> 0.11.1
Date: Tue, 27 Feb 2024 12:00:37 +0000
Message-ID: <288913.c1966392638@nixpkgs.nixlore.dev>
In-Reply-To: <288913@nixpkgs.nixlore.dev>
References: <288913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288913#issuecomment-1966392638
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

since python3Packages.duckdb is now broken due to recent pandas update from https://github.com/NixOS/nixpkgs/pull/289734 am planing to merge this change as it fixes the build.
