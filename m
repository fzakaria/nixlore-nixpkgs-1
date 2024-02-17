From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] duckdb,python311Packages.duckdb: aarch64-darwin tests runs DO NOT MERGE
Date: Sat, 17 Feb 2024 08:34:21 +0000
Message-ID: <289199.c1949900346@nixpkgs.nixlore.dev>
In-Reply-To: <289199@nixpkgs.nixlore.dev>
References: <289199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289199#issuecomment-1949900346
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

python unit test `test_query_interruption` is racy and can send a SIGINT to tests which follow it, sometimes. disabling test fixes build.
