From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psycopg2{,cffi}: use libpq instead of postgresql
Date: Sat, 01 Mar 2025 11:35:10 +0000
Message-ID: <384324.c2692160164@nixpkgs.nixlore.dev>
In-Reply-To: <384324@nixpkgs.nixlore.dev>
References: <384324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384324#issuecomment-2692160164
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested by cherry-picking onto master, since some reverse dependencies are currently broken on the base of staging that I am using here right now. All builds succeeded. (Edit: except for `python313Packages.psycopg2cffi`, which fails on master already for different reasons)
