From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 0.9.2 -> 0.10.0, python3Packages.sqlglot:20.9.0 -> 21.1, duckdb-engine: 0.9.2 -> 0.11.1
Date: Fri, 16 Feb 2024 03:10:53 +0000
Message-ID: <288913.c1947690544@nixpkgs.nixlore.dev>
In-Reply-To: <288913@nixpkgs.nixlore.dev>
References: <288913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288913#issuecomment-1947690544
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[edit] this is now fixed by disabling the racy test test_query_interruption
tried a build with 0.9.2 and it fails in the same way https://github.com/NixOS/nixpkgs/pull/289199#issuecomment-1947688141 so this is not a new issue specific to this build.
