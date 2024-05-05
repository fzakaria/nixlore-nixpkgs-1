From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages: fix pip build on python that does not ship with tomllib
Date: Sun, 05 May 2024 16:49:33 +0000
Message-ID: <309124.c2094874540@nixpkgs.nixlore.dev>
In-Reply-To: <309124@nixpkgs.nixlore.dev>
References: <309124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309124#issuecomment-2094874540
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the fix is to add tomli as a dependency for sphinx itself.  See https://github.com/sphinx-doc/sphinx/blob/c41aab829d667a6fb5c9e6e8daf2d4b47b7ddebe/pyproject.toml#L75.

I did that in #309235, and it is sufficient for pip to build.
