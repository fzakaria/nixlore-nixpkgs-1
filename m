From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql.withPackages: propagate out from dev output
Date: Thu, 17 Jul 2025 09:38:28 +0000
Message-ID: <425384.c3083364750@nixpkgs.nixlore.dev>
In-Reply-To: <425384@nixpkgs.nixlore.dev>
References: <425384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425384#issuecomment-3083364750
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is hacky enough that I wouldn't want to merge it without exploring other ideas first.

Note that there is a simple quick fix that can be done immediately, if other packages should be unbroken: Temporarily disable the check phase for `python3Packages.pgvector`: #426048.
